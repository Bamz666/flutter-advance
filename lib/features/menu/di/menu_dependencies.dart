import 'package:eatik_app/core/di/core_dependencies.dart';
import 'package:eatik_app/core/di/firebase_dependencies.dart';
import 'package:eatik_app/core/di/offline_dependencies.dart';
import 'package:eatik_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source_impl.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_local_data_source.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_remote_data_source_impl.dart';
import 'package:eatik_app/features/menu/data/local/menu_database.dart';
import 'package:eatik_app/features/menu/data/repositories/menu_firestore_repository.dart';
import 'package:eatik_app/features/menu/data/repositories/menu_offline_repository.dart';
import 'package:eatik_app/features/menu/data/repositories/menu_repository_impl.dart';
import 'package:eatik_app/features/menu/data/sync/menu_sync_service.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_repository.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_sync_repository.dart';
import 'package:eatik_app/features/menu/domain/usecases/add_menu.dart';
import 'package:eatik_app/features/menu/domain/usecases/delete_menu.dart';
import 'package:eatik_app/features/menu/domain/usecases/get_menus.dart';
import 'package:eatik_app/features/menu/domain/usecases/record_sale.dart';
import 'package:eatik_app/features/menu/domain/usecases/set_all_menu_status.dart';
import 'package:eatik_app/features/menu/domain/usecases/sync_menus.dart';
import 'package:eatik_app/features/menu/domain/usecases/toggle_menu_status.dart';
import 'package:eatik_app/features/menu/domain/usecases/watch_menus.dart';
import 'package:eatik_app/features/menu/domain/usecases/watch_pending_count.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Composition root fitur Menu.

// --- Implementasi REST (Modul 4). Tidak dipakai lagi.
final menuRemoteDataSourceProvider = Provider<MenuRemoteDataSource>((ref) {
  return MenuRemoteDataSourceImpl(ref.watch(apiClientProvider));
});

final menuRestRepositoryProvider = Provider<MenuRepository>((ref) {
  return MenuRepositoryImpl(ref.watch(menuRemoteDataSourceProvider));
});

// --- Firestore (Modul 6): kini berperan sebagai server sinkronisasi.
final menuFirestoreDataSourceProvider = Provider<MenuFirestoreDataSource>((
  ref,
) {
  return MenuFirestoreDataSourceImpl(
    ref.watch(firestoreProvider),
    ref.watch(currentUidProvider),
  );
});

final menuFirestoreRepositoryProvider = Provider<MenuRepository>((ref) {
  return MenuFirestoreRepository(ref.watch(menuFirestoreDataSourceProvider));
});

// --- Database lokal (Modul 8).
final menuDatabaseProvider = Provider<MenuDatabase>((ref) {
  final db = MenuDatabase();
  ref.onDispose(db.close);
  return db;
});

final menuLocalDataSourceProvider = Provider<MenuLocalDataSource>((ref) {
  return MenuLocalDataSource(
    ref.watch(menuDatabaseProvider),
    ref.watch(currentUidProvider),
  );
});

final menuSyncServiceProvider = Provider<MenuSyncService>((ref) {
  return MenuSyncService(
    ref.watch(menuLocalDataSourceProvider),
    ref.watch(menuFirestoreDataSourceProvider),
    ref.watch(connectivityServiceProvider),
  );
});

final menuOfflineRepositoryProvider = Provider<MenuOfflineRepository>((ref) {
  return MenuOfflineRepository(
    ref.watch(menuLocalDataSourceProvider),
    ref.watch(menuFirestoreRepositoryProvider),
    ref.watch(menuSyncServiceProvider),
    ref.watch(connectivityServiceProvider),
  );
});

/// Pilihan backend: kini repository offline-first.
final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return ref.watch(menuOfflineRepositoryProvider);
});

final menuSyncRepositoryProvider = Provider<MenuSyncRepository>((ref) {
  return ref.watch(menuOfflineRepositoryProvider);
});

// --- Use case.
final getMenusProvider = Provider<GetMenus>((ref) {
  return GetMenus(ref.watch(menuRepositoryProvider));
});

final watchMenusProvider = Provider<WatchMenus>((ref) {
  return WatchMenus(ref.watch(menuRepositoryProvider));
});

final addMenuProvider = Provider<AddMenu>((ref) {
  return AddMenu(ref.watch(menuRepositoryProvider));
});

final deleteMenuProvider = Provider<DeleteMenu>((ref) {
  return DeleteMenu(ref.watch(menuRepositoryProvider));
});

final toggleMenuStatusProvider = Provider<ToggleMenuStatus>((ref) {
  return ToggleMenuStatus(ref.watch(menuRepositoryProvider));
});

final setAllMenuStatusProvider = Provider<SetAllMenuStatus>((ref) {
  return SetAllMenuStatus(ref.watch(menuRepositoryProvider));
});

final recordSaleProvider = Provider<RecordSale>((ref) {
  return RecordSale(ref.watch(menuRepositoryProvider));
});

final syncMenusProvider = Provider<SyncMenus>((ref) {
  return SyncMenus(ref.watch(menuSyncRepositoryProvider));
});

final watchPendingCountProvider = Provider<WatchPendingCount>((ref) {
  return WatchPendingCount(ref.watch(menuSyncRepositoryProvider));
});
