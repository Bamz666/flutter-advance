import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/domain/entities/sync_summary.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_sync_repository.dart';

class SyncMenus {
  const SyncMenus(this._repository);

  final MenuSyncRepository _repository;

  Future<Result<SyncSummary>> call() => _repository.sync();
}
