import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/auth/domain/repositories/auth_repository.dart';

class RefreshSession {
  const RefreshSession(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call() => _repository.refreshSession();
}
