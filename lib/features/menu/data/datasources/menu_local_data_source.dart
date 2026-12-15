import 'package:drift/drift.dart';
import 'package:eatik_app/features/menu/data/local/menu_database.dart';
import 'package:eatik_app/features/menu/data/local/status_sinkron.dart';
import 'package:eatik_app/features/menu/data/models/menu_document.dart';

class MenuLocalDataSource {
  MenuLocalDataSource(this._db, this._uid);

  final MenuDatabase _db;
  final String? _uid;

  String get _pemilik {
    final uid = _uid;
    if (uid == null) throw StateError('Pengguna belum masuk.');
    return uid;
  }

  Selectable<MenuRow> _pilih({String? nama, String? kategori, int? batas}) {
    final pemilik = _pemilik;
    final kataKecil = nama?.trim().toLowerCase() ?? '';
    final pola = '%$kataKecil%';

    final query = _db.select(_db.menuTable)
      ..where((t) {
        Expression<bool> kondisi =
            t.ownerUid.equals(pemilik) &
            t.statusSinkron.equals(StatusSinkron.pendingDelete).not();
        if (kategori != null) kondisi = kondisi & t.kategori.equals(kategori);
        if (kataKecil.isNotEmpty) kondisi = kondisi & t.nama.lower().like(pola);
        return kondisi;
      })
      ..orderBy([(t) => OrderingTerm.asc(t.nama)]);

    if (batas != null) query.limit(batas);
    return query;
  }

  /// Stream: berubah otomatis setiap kali tabel berubah.
  Stream<List<MenuRow>> watchMenus({
    String? nama,
    String? kategori,
    required int batas,
  }) {
    return _pilih(nama: nama, kategori: kategori, batas: batas).watch();
  }

  Future<List<MenuRow>> getMenus({String? nama, String? kategori}) {
    return _pilih(nama: nama, kategori: kategori).get();
  }

  /// Menerapkan data dari server ke database lokal dalam satu transaksi.
  /// Baris yang masih punya perubahan lokal tidak ditimpa.
  Future<void> terapkanDariRemote(List<MenuDocument> dokumen) async {
    final pemilik = _pemilik;

    await _db.transaction(() async {
      final lokal = await (_db.select(
        _db.menuTable,
      )..where((t) => t.ownerUid.equals(pemilik))).get();

      final tertunda = {
        for (final baris in lokal)
          if (baris.statusSinkron != StatusSinkron.synced) baris.id,
      };
      final idRemote = <String>{};

      for (final doc in dokumen) {
        idRemote.add(doc.id);
        if (tertunda.contains(doc.id)) continue;
        await _db
            .into(_db.menuTable)
            .insertOnConflictUpdate(_keCompanion(pemilik, doc));
      }

      // Baris yang sudah sinkron tetapi hilang di server berarti dihapus di sana.
      for (final baris in lokal) {
        final hilangDiServer =
            baris.statusSinkron == StatusSinkron.synced &&
            !idRemote.contains(baris.id);
        if (hilangDiServer) {
          await (_db.delete(_db.menuTable)..where(
                (t) => t.ownerUid.equals(pemilik) & t.id.equals(baris.id),
              ))
              .go();
        }
      }
    });
  }

  Future<MenuRow?> ambilById(String id) {
    return (_db.select(_db.menuTable)
          ..where((t) => t.ownerUid.equals(_pemilik) & t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Baris yang punya perubahan lokal yang belum terkirim.
  Future<List<MenuRow>> ambilTertunda() {
    return (_db.select(_db.menuTable)..where(
          (t) =>
              t.ownerUid.equals(_pemilik) &
              t.statusSinkron.equals(StatusSinkron.synced).not(),
        ))
        .get();
  }

  Stream<int> watchJumlahTertunda() {
    return (_db.select(_db.menuTable)..where(
          (t) =>
              t.ownerUid.equals(_pemilik) &
              t.statusSinkron.equals(StatusSinkron.synced).not(),
        ))
        .watch()
        .map((baris) => baris.length);
  }

  /// Menyimpan menu baru buatan lokal. Id sudah dibuat di perangkat.
  Future<void> simpanBaru(MenuDocument doc) async {
    final sekarang = DateTime.now().millisecondsSinceEpoch;

    await _db
        .into(_db.menuTable)
        .insert(
          MenuTableCompanion(
            ownerUid: Value(_pemilik),
            id: Value(doc.id),
            nama: Value(doc.nama),
            harga: Value(doc.harga),
            deskripsi: Value(doc.deskripsi),
            kategori: Value(doc.kategori),
            status: Value(doc.status),
            dibuatPada: Value(sekarang),
            statusSinkron: const Value(StatusSinkron.pendingCreate),
            dimodifikasiLokal: Value(sekarang),
          ),
        );
  }

  Future<void> ubahStatus(String id, String statusBaru) async {
    final baris = await ambilById(id);
    if (baris == null) return;
    await _tulisStatus(baris, statusBaru);
  }

  Future<void> ubahStatusSemua(String statusBaru) async {
    await _db.transaction(() async {
      for (final baris in await getMenus()) {
        await _tulisStatus(baris, statusBaru);
      }
    });
  }

  Future<void> _tulisStatus(MenuRow baris, String statusBaru) async {
    if (baris.status == statusBaru) return;

    // Menu yang belum pernah dikirim tetap berstatus pending_create.
    final sinkron = baris.statusSinkron == StatusSinkron.pendingCreate
        ? StatusSinkron.pendingCreate
        : StatusSinkron.pendingUpdate;

    await (_db.update(_db.menuTable)..where(
          (t) => t.ownerUid.equals(baris.ownerUid) & t.id.equals(baris.id),
        ))
        .write(
          MenuTableCompanion(
            status: Value(statusBaru),
            statusSinkron: Value(sinkron),
            dimodifikasiLokal: Value(DateTime.now().millisecondsSinceEpoch),
          ),
        );
  }

  Future<void> tandaiTerhapus(String id) async {
    final baris = await ambilById(id);
    if (baris == null) return;

    // Belum pernah ada di server: cukup dibuang.
    if (baris.statusSinkron == StatusSinkron.pendingCreate) {
      await hapusPermanen(id);
      return;
    }

    await (_db.update(
      _db.menuTable,
    )..where((t) => t.ownerUid.equals(_pemilik) & t.id.equals(id))).write(
      MenuTableCompanion(
        statusSinkron: const Value(StatusSinkron.pendingDelete),
        dimodifikasiLokal: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> hapusPermanen(String id) async {
    await (_db.delete(
      _db.menuTable,
    )..where((t) => t.ownerUid.equals(_pemilik) & t.id.equals(id))).go();
  }

  Future<void> tandaiSinkron(String id) async {
    await (_db.update(
      _db.menuTable,
    )..where((t) => t.ownerUid.equals(_pemilik) & t.id.equals(id))).write(
      const MenuTableCompanion(
        statusSinkron: Value(StatusSinkron.synced),
        dimodifikasiLokal: Value<int?>(null),
      ),
    );
  }

  MenuTableCompanion _keCompanion(String pemilik, MenuDocument doc) {
    return MenuTableCompanion(
      ownerUid: Value(pemilik),
      id: Value(doc.id),
      nama: Value(doc.nama),
      harga: Value(doc.harga),
      deskripsi: Value(doc.deskripsi),
      kategori: Value(doc.kategori),
      status: Value(doc.status),
      terjual: Value(doc.terjual),
      dibuatPada: Value(doc.dibuatPada?.millisecondsSinceEpoch),
      diperbaruiPada: Value(doc.diperbaruiPada?.millisecondsSinceEpoch),
      statusSinkron: const Value(StatusSinkron.synced),
      dimodifikasiLokal: const Value<int?>(null),
    );
  }
}
