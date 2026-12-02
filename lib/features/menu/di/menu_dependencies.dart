import 'package:eatik_app/core/di/core_dependencies.dart';
import 'package:eatik_app/core/di/firebase_dependencies.dart';
import 'package:eatik_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source_impl.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_remote_data_source_impl.dart';
import 'package:eatik_app/features/menu/data/repositories/menu_firestore_repository.dart';
import 'package:eatik_app/features/menu/data/repositories/menu_repository_impl.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_repository.dart';
import 'package:eatik_app/features/menu/domain/usecases/add_menu.dart';
import 'package:eatik_app/features/menu/domain/usecases/delete_menu.dart';
import 'package:eatik_app/features/menu/domain/usecases/get_menus.dart';
import 'package:eatik_app/features/menu/domain/usecases/record_sale.dart';
import 'package:eatik_app/features/menu/domain/usecases/set_all_menu_status.dart';
import 'package:eatik_app/features/menu/domain/usecases/toggle_menu_status.dart';
import 'package:eatik_app/features/menu/domain/usecases/watch_menus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Composition root fitur Menu.

// --- Implementasi REST (Modul 4). Tidak dipakai lagi karena butuh login REST.
final menuRemoteDataSourceProvider = Provider<MenuRemoteDataSource>((ref) {
  return MenuRemoteDataSourceImpl(ref.watch(apiClientProvider));
});

final menuRestRepositoryProvider = Provider<MenuRepository>((ref) {
  return MenuRepositoryImpl(ref.watch(menuRemoteDataSourceProvider));
});

// --- Implementasi Firestore (Modul 6).
final menuFirestoreDataSourceProvider = Provider<MenuFirestoreDataSource>((
  ref,
) {
  return MenuFirestoreDataSourceImpl(
    ref.watch(firestoreProvider),
    ref.watch(currentUidProvider),
  );
});

/// Pilihan backend: ganti satu baris ini untuk berpindah antara
/// Firestore dan REST.
final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return MenuFirestoreRepository(ref.watch(menuFirestoreDataSourceProvider));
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
