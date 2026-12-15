import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:eatik_app/core/connectivity/connectivity_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService(Connectivity());
});

/// Status koneksi: nilai awal dari pengecekan, lalu mengikuti perubahan.
final isOnlineProvider = StreamProvider<bool>((ref) async* {
  final layanan = ref.watch(connectivityServiceProvider);
  yield await layanan.sedangOnline;
  yield* layanan.perubahan;
});
