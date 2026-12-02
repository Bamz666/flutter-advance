import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/domain/entities/menu.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_repository.dart';

class SetAllMenuStatus {
  const SetAllMenuStatus(this._repository);

  final MenuRepository _repository;

  Future<Result<void>> call(StatusMenu status) {
    return _repository.setAllStatus(status);
  }
}
