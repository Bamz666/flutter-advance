import 'dart:async';
import 'dart:io';

import 'package:eatik_app/core/connectivity/connectivity_service.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_local_data_source.dart';
import 'package:eatik_app/features/menu/data/local/menu_database.dart';
import 'package:eatik_app/features/menu/data/local/menu_row_mapper.dart';
import 'package:eatik_app/features/menu/data/local/status_sinkron.dart';
import 'package:eatik_app/features/menu/domain/entities/sync_summary.dart';

class MenuSyncService {
  MenuSyncService(this._local, this._remote, this._connectivity);

  final MenuLocalDataSource _local;
  final MenuFirestoreDataSource _remote;
  final ConnectivityService _connectivity;

  static const _batasWaktu = Duration(seconds: 15);

  bool _sedangBerjalan = false;

  Future<SyncSummary> sinkronkan() async {
    if (_sedangBerjalan) return const SyncSummary();

    if (!await _connectivity.sedangOnline) {
      throw const SocketException('Tidak ada koneksi internet.');
    }

    _sedangBerjalan = true;
    try {
      var terkirim = 0;
      var konflik = 0;
      var gagal = 0;

      // 1. Kirim antrian perubahan lokal.
      for (final baris in await _local.ambilTertunda()) {
        try {
          final adaKonflik = await _dorong(baris).timeout(_batasWaktu);
          terkirim++;
          if (adaKonflik) konflik++;
        } on Object {
          // Tetap tertunda; dicoba lagi pada sinkronisasi berikutnya.
          gagal++;
        }
      }

      // 2. Tarik data terbaru dari server.
      final dokumen = await _remote.fetchMenus().timeout(_batasWaktu);
      await _local.terapkanDariRemote(dokumen);

      return SyncSummary(
        diterima: dokumen.length,
        terkirim: terkirim,
        konflik: konflik,
        gagal: gagal,
      );
    } finally {
      _sedangBerjalan = false;
    }
  }

  /// Mengirim satu perubahan. Mengembalikan true bila terjadi konflik.
  Future<bool> _dorong(MenuRow baris) async {
    switch (baris.statusSinkron) {
      case StatusSinkron.pendingCreate:
        await _remote.setMenu(baris.toDocument());
        await _local.tandaiSinkron(baris.id);
        return false;

      case StatusSinkron.pendingDelete:
        await _remote.deleteMenu(baris.id);
        await _local.hapusPermanen(baris.id);
        return false;

      case StatusSinkron.pendingUpdate:
        final hasil = await _remote.pushStatus(
          id: baris.id,
          status: baris.status,
          dasarMs: baris.diperbaruiPada ?? 0,
          lokalMs: baris.dimodifikasiLokal ?? 0,
        );

        switch (hasil) {
          case HasilPush.diterapkan:
            await _local.tandaiSinkron(baris.id);
            return false;
          case HasilPush.lokalMenang:
            await _local.tandaiSinkron(baris.id);
            return true;
          case HasilPush.remoteMenang:
            // Perubahan lokal dibuang; langkah tarik akan menimpa baris ini.
            await _local.tandaiSinkron(baris.id);
            return true;
          case HasilPush.dihapusRemote:
            await _local.hapusPermanen(baris.id);
            return true;
        }
    }

    return false;
  }
}
