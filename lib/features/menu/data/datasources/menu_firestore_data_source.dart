import 'package:eatik_app/features/menu/data/models/menu_document.dart';

abstract interface class MenuFirestoreDataSource {
  Future<List<MenuDocument>> fetchMenus({String? kategori});

  Future<MenuDocument> createMenu(MenuDocument menu);

  Future<void> deleteMenu(String id);
}
