import 'dart:async';
import 'dart:io';

import 'package:eatik_app/core/connectivity/connectivity_service.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_local_data_source.dart';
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
      final dokumen = await _remote.fetchMenus().timeout(_batasWaktu);
      await _local.terapkanDariRemote(dokumen);
      return SyncSummary(diterima: dokumen.length);
    } finally {
      _sedangBerjalan = false;
    }
  }
}
