import 'dart:async';
import 'dart:math';

import 'package:eatik_app/core/connectivity/connectivity_service.dart';
import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/core/firebase/safe_firebase_call.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_local_data_source.dart';
import 'package:eatik_app/features/menu/data/local/menu_database.dart';
import 'package:eatik_app/features/menu/data/local/menu_row_mapper.dart';
import 'package:eatik_app/features/menu/data/local/status_sinkron.dart';
import 'package:eatik_app/features/menu/data/models/menu_document.dart';
import 'package:eatik_app/features/menu/data/sync/menu_sync_service.dart';
import 'package:eatik_app/features/menu/domain/entities/menu.dart';
import 'package:eatik_app/features/menu/domain/entities/sync_summary.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_repository.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_sync_repository.dart';

class MenuOfflineRepository implements MenuRepository, MenuSyncRepository {
  MenuOfflineRepository(
    this._local,
    this._remoteRepository,
    this._sync,
    this._connectivity,
  );

  final MenuLocalDataSource _local;

  /// Repository Firestore, hanya dipakai untuk operasi yang butuh server.
  final MenuRepository _remoteRepository;
  final MenuSyncService _sync;
  final ConnectivityService _connectivity;

  Menu _keEntity(MenuRow baris) {
    return baris.toDocument().toEntity(
      tertunda: baris.statusSinkron != StatusSinkron.synced,
    );
  }

  /// Id unik yang dibuat di perangkat, sehingga menu baru punya id yang sama
  /// di database lokal dan di server.
  String _idBaru() {
    final waktu = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    final acak = Random().nextInt(1 << 31).toRadixString(36);
    return 'm$waktu$acak';
  }

  // ---------- Membaca: selalu dari database lokal ----------

  @override
  Stream<Result<List<Menu>>> watchMenus({
    String? nama,
    KategoriMenu? kategori,
    int batas = 20,
  }) {
    final sumber = _local
        .watchMenus(nama: nama, kategori: kategori?.name, batas: batas)
        .map((baris) => baris.map(_keEntity).toList());
    return safeFirebaseStream(sumber);
  }

  @override
  Future<Result<List<Menu>>> getMenus({String? nama, KategoriMenu? kategori}) {
    return safeFirebaseCall(() async {
      final baris = await _local.getMenus(nama: nama, kategori: kategori?.name);
      return baris.map(_keEntity).toList();
    });
  }

  // ---------- Menulis: ke database lokal, tanpa menunggu jaringan ----------

  @override
  Future<Result<Menu>> addMenu({
    required String nama,
    required double harga,
    required KategoriMenu kategori,
    required StatusMenu status,
    String? deskripsi,
  }) {
    return safeFirebaseCall(() async {
      final dokumen = MenuDocument(
        id: _idBaru(),
        nama: nama,
        harga: harga,
        deskripsi: deskripsi,
        kategori: kategori.name,
        status: status.name,
      );
      await _local.simpanBaru(dokumen);
      return dokumen.toEntity(tertunda: true);
    });
  }

  @override
  Future<Result<void>> deleteMenu(String id) {
    return safeFirebaseCall(() => _local.tandaiTerhapus(id));
  }

  @override
  Future<Result<void>> toggleStatus(String id) {
    return safeFirebaseCall(() async {
      final baris = await _local.ambilById(id);
      if (baris == null) throw StateError('Menu tidak ditemukan.');

      final baru = baris.status == StatusMenu.habis.name
          ? StatusMenu.tersedia.name
          : StatusMenu.habis.name;
      await _local.ubahStatus(id, baru);
    });
  }

  @override
  Future<Result<void>> setAllStatus(StatusMenu status) {
    return safeFirebaseCall(() => _local.ubahStatusSemua(status.name));
  }

  /// Pengecualian: increment membutuhkan server, jadi hanya saat online.
  @override
  Future<Result<void>> recordSale(String id) async {
    final baris = await _local.ambilById(id);
    if (baris != null && baris.statusSinkron != StatusSinkron.synced) {
      return Failed(
        const ValidationFailure(
          'Menu ini belum tersinkron. Tunggu sinkronisasi selesai.',
        ),
      );
    }

    if (!await _connectivity.sedangOnline) {
      return Failed(
        const NetworkFailure(
          'Mencatat penjualan membutuhkan koneksi internet.',
        ),
      );
    }

    final hasil = await _remoteRepository.recordSale(id);
    if (hasil case Success()) unawaited(_tarikDiLatarBelakang());
    return hasil;
  }

  Future<void> _tarikDiLatarBelakang() async {
    try {
      await _sync.sinkronkan();
    } on Object {
      // Gagal menarik: data lokal tetap dipakai.
    }
  }

  // ---------- Sinkronisasi ----------

  @override
  Future<Result<SyncSummary>> sync() => safeFirebaseCall(_sync.sinkronkan);

  @override
  Stream<int> watchPendingCount() => _local.watchJumlahTertunda();
}
