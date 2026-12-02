import 'package:firebase_auth/firebase_auth.dart';

abstract interface class AuthRemoteDataSource {
  Stream<User?> userChanges();

  Future<User> register({
    required String nama,
    required String email,
    required String password,
  });

  Future<User> login({required String email, required String password});

  Future<void> sendPasswordReset(String email);

  Future<void> sendEmailVerification();

  Future<void> reload();

  Future<void> logout();
}
