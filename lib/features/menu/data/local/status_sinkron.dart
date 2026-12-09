/// Status sebuah baris terhadap server.
abstract final class StatusSinkron {
  static const synced = 'synced';
  static const pendingCreate = 'pending_create';
  static const pendingUpdate = 'pending_update';
  static const pendingDelete = 'pending_delete';
}
