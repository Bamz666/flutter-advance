import 'package:eatik_app/features/auth/domain/entities/auth_session.dart';
import 'package:eatik_app/features/auth/domain/repositories/auth_repository.dart';

class ObserveSession {
  const ObserveSession(this._repository);

  final AuthRepository _repository;

  Stream<AuthSession?> call() => _repository.observeSession();
}
