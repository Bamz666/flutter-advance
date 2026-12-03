import 'dart:async';

import 'package:eatik_app/app/router/app_router.dart';
import 'package:eatik_app/core/di/firebase_dependencies.dart';
import 'package:eatik_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pekerjaan yang dijalankan sejak aplikasi dibuka, di luar tampilan.
final appBootProvider = Provider<void>((ref) {
  final sudahMasuk = ref.watch(
    authStateProvider.select((state) => state.value != null),
  );
  if (!sudahMasuk) return;

  final notifikasi = ref.watch(notificationServiceProvider);
  final router = ref.watch(routerProvider);

  // Ketukan notifikasi membawa alamat; router yang berpindah halaman.
  // Guard login pada router tetap berlaku.
  unawaited(notifikasi.mulai(onBuka: (lokasi) => router.go(lokasi)));

  ref.onDispose(notifikasi.berhenti);
});
