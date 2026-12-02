import 'package:eatik_app/features/menu/data/models/menu_document.dart';

abstract interface class MenuFirestoreDataSource {
  Future<List<MenuDocument>> fetchMenus({String? kategori});

  Stream<List<MenuDocument>> watchMenus({String? kategori, required int batas});

  Future<MenuDocument> createMenu(MenuDocument menu);

  Future<void> deleteMenu(String id);

  Future<void> toggleStatus(String id);

  Future<void> setAllStatus(String status);

  Future<void> recordSale(String id);
}
