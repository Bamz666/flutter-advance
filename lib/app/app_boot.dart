import 'dart:async';

import 'package:eatik_app/app/router/app_router.dart';
import 'package:eatik_app/core/di/firebase_dependencies.dart';
import 'package:eatik_app/core/di/offline_dependencies.dart';
import 'package:eatik_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:eatik_app/features/menu/presentation/providers/sync_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pekerjaan yang dijalankan sejak aplikasi dibuka, di luar tampilan.
final appBootProvider = Provider<void>((ref) {
  // Kaitkan id pengguna (bukan email atau nama) pada data monitoring.
  final monitor = ref.watch(appMonitorProvider);
  ref.listen(authStateProvider, (previous, next) {
    unawaited(monitor.setUser(next.value?.uid));
  }, fireImmediately: true);

  final sudahMasuk = ref.watch(
    authStateProvider.select((state) => state.value != null),
  );
  if (!sudahMasuk) return;

  // Sinkronisasi saat masuk, dan setiap kali koneksi kembali.
  final sinkron = ref.read(syncProvider.notifier);
  ref.listen(isOnlineProvider, (previous, next) {
    final sebelumnya = previous?.value ?? false;
    final sekarang = next.value ?? false;
    if (!sebelumnya && sekarang) unawaited(sinkron.sinkronkan());
  }, fireImmediately: true);

  final notifikasi = ref.watch(notificationServiceProvider);
  final router = ref.watch(routerProvider);

  unawaited(notifikasi.mulai(onBuka: (lokasi) => router.go(lokasi)));

  ref.onDispose(notifikasi.berhenti);
});
