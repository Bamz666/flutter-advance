import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/auth/domain/entities/auth_session.dart';
import 'package:eatik_app/features/auth/domain/repositories/auth_repository.dart';

class Login {
  const Login(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthSession>> call({
    required String email,
    required String password,
  }) async {
    final alamat = email.trim();

    if (alamat.isEmpty || password.isEmpty) {
      return const Failed(ValidationFailure('Email dan password wajib diisi.'));
    }
    if (!alamat.contains('@')) {
      return const Failed(ValidationFailure('Format email tidak valid.'));
    }
    return _repository.login(email: alamat, password: password);
  }
}
