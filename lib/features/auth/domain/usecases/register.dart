import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/auth/domain/entities/auth_session.dart';
import 'package:eatik_app/features/auth/domain/repositories/auth_repository.dart';

class Register {
  const Register(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthSession>> call({
    required String nama,
    required String email,
    required String password,
  }) async {
    final namaBersih = nama.trim();
    final alamat = email.trim();

    if (namaBersih.isEmpty || alamat.isEmpty) {
      return const Failed(ValidationFailure('Nama dan email wajib diisi.'));
    }
    if (!alamat.contains('@')) {
      return const Failed(ValidationFailure('Format email tidak valid.'));
    }
    if (password.length < 6) {
      return const Failed(ValidationFailure('Password minimal 6 karakter.'));
    }
    return _repository.register(
      nama: namaBersih,
      email: alamat,
      password: password,
    );
  }
}
