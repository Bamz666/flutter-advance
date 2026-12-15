import 'dart:async';
import 'dart:math' as math;

import 'package:eatik_app/core/di/offline_dependencies.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/di/menu_dependencies.dart';
import 'package:eatik_app/features/menu/domain/entities/sync_summary.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SyncState extends Equatable {
  const SyncState({this.sedangSinkron = false, this.terakhir, this.pesanError});

  final bool sedangSinkron;
  final SyncSummary? terakhir;
  final String? pesanError;

  @override
  List<Object?> get props => [sedangSinkron, terakhir, pesanError];
}

class SyncNotifier extends Notifier<SyncState> {
  static const _maksPercobaan = 5;

  Timer? _ulang;
  int _percobaan = 0;

  @override
  SyncState build() {
    ref.onDispose(() => _ulang?.cancel());
    return const SyncState();
  }

  Future<void> sinkronkan() async {
    if (state.sedangSinkron) return;

    // Saat offline, tunggu koneksi kembali (lihat app_boot.dart).
    final online = ref.read(isOnlineProvider).value ?? true;
    if (!online) return;

    _ulang?.cancel();
    state = SyncState(sedangSinkron: true, terakhir: state.terakhir);

    final hasil = await ref.read(syncMenusProvider)();
    if (!ref.mounted) return;

    switch (hasil) {
      case Success(:final data):
        state = SyncState(terakhir: data);
        if (data.gagal > 0) {
          _jadwalkanUlang();
        } else {
          _percobaan = 0;
        }
      case Failed(:final failure):
        state = SyncState(pesanError: failure.message);
        _jadwalkanUlang();
    }
  }

  /// Exponential backoff: 5, 10, 20, 40, lalu 60 detik.
  void _jadwalkanUlang() {
    if (_percobaan >= _maksPercobaan) return;

    final detik = math.min(5 * (1 << _percobaan), 60);
    _percobaan++;
    _ulang = Timer(Duration(seconds: detik), () => unawaited(sinkronkan()));
  }
}

final syncProvider = NotifierProvider<SyncNotifier, SyncState>(
  SyncNotifier.new,
);

/// Jumlah perubahan lokal yang belum terkirim.
final pendingCountProvider = StreamProvider.autoDispose<int>((ref) {
  return ref.watch(watchPendingCountProvider)();
});
