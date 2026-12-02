import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/auth/domain/entities/auth_session.dart';

abstract interface class AuthRepository {
  /// Mengeluarkan sesi saat ini, atau null bila belum masuk.
  Stream<AuthSession?> observeSession();

  Future<Result<AuthSession>> register({
    required String nama,
    required String email,
    required String password,
  });

  Future<Result<AuthSession>> login({
    required String email,
    required String password,
  });

  Future<Result<void>> sendPasswordReset(String email);

  Future<Result<void>> sendEmailVerification();

  /// Memuat ulang data pengguna, misalnya setelah email diverifikasi.
  Future<Result<void>> refreshSession();

  Future<void> logout();
}
