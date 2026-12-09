import 'dart:async';

import 'package:eatik_app/core/connectivity/connectivity_service.dart';
import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/core/firebase/safe_firebase_call.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_local_data_source.dart';
import 'package:eatik_app/features/menu/data/local/menu_database.dart';
import 'package:eatik_app/features/menu/data/local/menu_row_mapper.dart';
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

  /// Repository Firestore, dipakai untuk menulis ke server.
  final MenuRepository _remoteRepository;
  final MenuSyncService _sync;
  final ConnectivityService _connectivity;

  Menu _keEntity(MenuRow baris) => baris.toDocument().toEntity();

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

  // ---------- Menulis: sementara hanya saat online ----------

  /// Menjalankan operasi tulis ke server, lalu menarik data terbaru.
  Future<Result<T>> _hanyaOnline<T>(Future<Result<T>> Function() aksi) async {
    if (!await _connectivity.sedangOnline) {
      return Failed(
        const NetworkFailure(
          'Sedang offline. Perubahan membutuhkan koneksi internet.',
        ),
      );
    }

    final hasil = await aksi();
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

  @override
  Future<Result<Menu>> addMenu({
    required String nama,
    required double harga,
    required KategoriMenu kategori,
    required StatusMenu status,
    String? deskripsi,
  }) {
    return _hanyaOnline(
      () => _remoteRepository.addMenu(
        nama: nama,
        harga: harga,
        kategori: kategori,
        status: status,
        deskripsi: deskripsi,
      ),
    );
  }

  @override
  Future<Result<void>> deleteMenu(String id) {
    return _hanyaOnline(() => _remoteRepository.deleteMenu(id));
  }

  @override
  Future<Result<void>> toggleStatus(String id) {
    return _hanyaOnline(() => _remoteRepository.toggleStatus(id));
  }

  @override
  Future<Result<void>> setAllStatus(StatusMenu status) {
    return _hanyaOnline(() => _remoteRepository.setAllStatus(status));
  }

  @override
  Future<Result<void>> recordSale(String id) {
    return _hanyaOnline(() => _remoteRepository.recordSale(id));
  }

  // ---------- Sinkronisasi ----------

  @override
  Future<Result<SyncSummary>> sync() => safeFirebaseCall(_sync.sinkronkan);

  @override
  Stream<int> watchPendingCount() {
    // Belum ada antrian perubahan. Diisi pada Pertemuan 17.
    return Stream.value(0);
  }
}
