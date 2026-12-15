import 'dart:async';

import 'package:eatik_app/core/di/offline_dependencies.dart';
import 'package:eatik_app/features/menu/presentation/providers/sync_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SyncStatusBanner extends ConsumerWidget {
  const SyncStatusBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Memberi tahu pengguna bila konflik data diselesaikan saat sinkronisasi.
    ref.listen(syncProvider, (previous, next) {
      final konflik = next.terakhir?.konflik ?? 0;
      if (konflik > 0 && previous?.terakhir != next.terakhir) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '$konflik konflik data diselesaikan (versi terbaru menang).',
            ),
          ),
        );
      }
    });

    final scheme = Theme.of(context).colorScheme;
    final online = ref.watch(isOnlineProvider).value ?? true;
    final sync = ref.watch(syncProvider);
    final tertunda = ref.watch(pendingCountProvider).value ?? 0;
    final pesanError = sync.pesanError;

    IconData ikon;
    String teks;
    Color latar;
    Widget? aksi;

    if (!online) {
      ikon = Icons.cloud_off_rounded;
      teks = tertunda > 0
          ? 'Offline. $tertunda perubahan akan dikirim saat online.'
          : 'Offline. Menampilkan data tersimpan.';
      latar = scheme.secondaryContainer;
    } else if (sync.sedangSinkron) {
      ikon = Icons.sync_rounded;
      teks = 'Menyinkronkan...';
      latar = scheme.primaryContainer;
    } else if (pesanError != null) {
      ikon = Icons.sync_problem_rounded;
      teks = pesanError;
      latar = scheme.errorContainer;
      aksi = TextButton(
        onPressed: () =>
            unawaited(ref.read(syncProvider.notifier).sinkronkan()),
        child: const Text('Coba Lagi'),
      );
    } else if (tertunda > 0) {
      ikon = Icons.cloud_upload_outlined;
      teks = '$tertunda perubahan menunggu sinkronisasi';
      latar = scheme.secondaryContainer;
      aksi = TextButton(
        onPressed: () =>
            unawaited(ref.read(syncProvider.notifier).sinkronkan()),
        child: const Text('Sinkronkan'),
      );
    } else {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      color: latar,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Icon(ikon, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(teks, style: Theme.of(context).textTheme.bodySmall),
          ),
          ?aksi,
        ],
      ),
    );
  }
}
