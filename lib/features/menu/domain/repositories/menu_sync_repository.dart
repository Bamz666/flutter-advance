import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/domain/entities/sync_summary.dart';

abstract interface class MenuSyncRepository {
  /// Menyinkronkan data lokal dengan server.
  Future<Result<SyncSummary>> sync();

  /// Jumlah perubahan lokal yang belum terkirim.
  Stream<int> watchPendingCount();
}
