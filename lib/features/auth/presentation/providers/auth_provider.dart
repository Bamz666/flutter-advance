import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/auth/di/auth_dependencies.dart';
import 'package:eatik_app/features/auth/domain/entities/auth_session.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State: sesi pengguna saat ini, atau null bila belum masuk.
final authStateProvider = StreamProvider<AuthSession?>((ref) {
  return ref.watch(observeSessionProvider)();
});

/// Id pengguna yang sedang masuk (dipakai pada Pertemuan 11).
final currentUidProvider = Provider<String?>((ref) {
  return ref.watch(authStateProvider).value?.uid;
});

/// Aksi autentikasi. Setiap aksi mengembalikan null bila berhasil,
/// atau Failure bila gagal.
class AuthController extends Notifier<void> {
  @override
  void build() {}

  Future<Failure?> masuk({
    required String email,
    required String password,
  }) async {
    final hasil = await ref.read(loginProvider)(
      email: email,
      password: password,
    );
    return _gagal(hasil);
  }

  Future<Failure?> daftar({
    required String nama,
    required String email,
    required String password,
  }) async {
    final hasil = await ref.read(registerProvider)(
      nama: nama,
      email: email,
      password: password,
    );

    // Akun baru langsung dikirimi email verifikasi (hasilnya diabaikan).
    if (hasil case Success()) {
      await ref.read(sendEmailVerificationProvider)();
    }
    return _gagal(hasil);
  }

  Future<Failure?> kirimReset(String email) async {
    return _gagal(await ref.read(resetPasswordProvider)(email));
  }

  Future<Failure?> kirimVerifikasi() async {
    return _gagal(await ref.read(sendEmailVerificationProvider)());
  }

  Future<void> segarkan() async {
    await ref.read(refreshSessionProvider)();
  }

  Future<void> keluar() => ref.read(logoutProvider)();

  Failure? _gagal<T>(Result<T> hasil) {
    return switch (hasil) {
      Success() => null,
      Failed(:final failure) => failure,
    };
  }
}

final authControllerProvider = NotifierProvider<AuthController, void>(
  AuthController.new,
);
