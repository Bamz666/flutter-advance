import 'package:eatik_app/features/menu/domain/repositories/menu_sync_repository.dart';

class WatchPendingCount {
  const WatchPendingCount(this._repository);

  final MenuSyncRepository _repository;

  Stream<int> call() => _repository.watchPendingCount();
}
