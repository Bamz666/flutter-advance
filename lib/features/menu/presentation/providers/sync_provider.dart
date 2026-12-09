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
  @override
  SyncState build() => const SyncState();

  Future<void> sinkronkan() async {
    if (state.sedangSinkron) return;

    // Saat offline, tunggu koneksi kembali (lihat app_boot.dart).
    final online = ref.read(isOnlineProvider).value ?? true;
    if (!online) return;

    state = SyncState(sedangSinkron: true, terakhir: state.terakhir);

    final hasil = await ref.read(syncMenusProvider)();
    if (!ref.mounted) return;

    state = switch (hasil) {
      Success(:final data) => SyncState(terakhir: data),
      Failed(:final failure) => SyncState(pesanError: failure.message),
    };
  }
}

final syncProvider = NotifierProvider<SyncNotifier, SyncState>(
  SyncNotifier.new,
);

/// Jumlah perubahan lokal yang belum terkirim.
final pendingCountProvider = StreamProvider.autoDispose<int>((ref) {
  return ref.watch(watchPendingCountProvider)();
});
