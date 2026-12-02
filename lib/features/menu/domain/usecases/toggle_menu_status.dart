import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_repository.dart';

class ToggleMenuStatus {
  const ToggleMenuStatus(this._repository);

  final MenuRepository _repository;

  Future<Result<void>> call(String id) => _repository.toggleStatus(id);
}
