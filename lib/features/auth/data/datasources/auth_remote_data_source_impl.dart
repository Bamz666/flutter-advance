import 'package:eatik_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._auth);

  final FirebaseAuth _auth;

  @override
  Stream<User?> userChanges() => _auth.userChanges();

  @override
  Future<User> register({
    required String nama,
    required String email,
    required String password,
  }) async {
    final kredensial = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = _wajibAda(kredensial.user);

    await user.updateDisplayName(nama);
    await user.reload();
    return _auth.currentUser ?? user;
  }

  @override
  Future<User> login({required String email, required String password}) async {
    final kredensial = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _wajibAda(kredensial.user);
  }

  @override
  Future<void> sendPasswordReset(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> sendEmailVerification() async {
    await _wajibAda(_auth.currentUser).sendEmailVerification();
  }

  @override
  Future<void> reload() async {
    await _auth.currentUser?.reload();
  }

  @override
  Future<void> logout() => _auth.signOut();

  User _wajibAda(User? user) {
    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'Pengguna tidak tersedia.',
      );
    }
    return user;
  }
}
