import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/auth/domain/repositories/auth_repository.dart';

class ResetPassword {
  const ResetPassword(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call(String email) async {
    final alamat = email.trim();
    if (!alamat.contains('@')) {
      return const Failed(
        ValidationFailure('Isi email yang valid terlebih dahulu.'),
      );
    }
    return _repository.sendPasswordReset(alamat);
  }
}
