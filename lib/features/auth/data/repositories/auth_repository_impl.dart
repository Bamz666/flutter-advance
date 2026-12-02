import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/core/firebase/safe_firebase_call.dart';
import 'package:eatik_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:eatik_app/features/auth/domain/entities/auth_session.dart';
import 'package:eatik_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  Stream<AuthSession?> observeSession() {
    return _remote.userChanges().map(
      (user) => user == null ? null : _keSesi(user),
    );
  }

  @override
  Future<Result<AuthSession>> register({
    required String nama,
    required String email,
    required String password,
  }) {
    return safeFirebaseCall(() async {
      final user = await _remote.register(
        nama: nama,
        email: email,
        password: password,
      );
      return _keSesi(user);
    });
  }

  @override
  Future<Result<AuthSession>> login({
    required String email,
    required String password,
  }) {
    return safeFirebaseCall(() async {
      final user = await _remote.login(email: email, password: password);
      return _keSesi(user);
    });
  }

  @override
  Future<Result<void>> sendPasswordReset(String email) {
    return safeFirebaseCall(() => _remote.sendPasswordReset(email));
  }

  @override
  Future<Result<void>> sendEmailVerification() {
    return safeFirebaseCall(_remote.sendEmailVerification);
  }

  @override
  Future<Result<void>> refreshSession() {
    return safeFirebaseCall(_remote.reload);
  }

  @override
  Future<void> logout() => _remote.logout();

  AuthSession _keSesi(User user) {
    return AuthSession(
      uid: user.uid,
      email: user.email ?? '',
      nama: user.displayName ?? '',
      emailTerverifikasi: user.emailVerified,
    );
  }
}
