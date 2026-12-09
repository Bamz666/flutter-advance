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
