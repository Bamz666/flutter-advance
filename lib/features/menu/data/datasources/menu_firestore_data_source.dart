import 'package:eatik_app/features/menu/data/models/menu_document.dart';

/// Hasil mengirim perubahan status ke server.
enum HasilPush { diterapkan, lokalMenang, remoteMenang, dihapusRemote }

abstract interface class MenuFirestoreDataSource {
  Future<List<MenuDocument>> fetchMenus({String? kategori});

  Stream<List<MenuDocument>> watchMenus({String? kategori, required int batas});

  Future<MenuDocument> createMenu(MenuDocument menu);

  /// Membuat dokumen dengan id yang sudah ditentukan (dibuat di perangkat).
  Future<void> setMenu(MenuDocument menu);

  Future<void> deleteMenu(String id);

  Future<void> toggleStatus(String id);

  Future<void> setAllStatus(String status);

  Future<void> recordSale(String id);

  /// Mengirim perubahan status dengan pengecekan konflik.
  Future<HasilPush> pushStatus({
    required String id,
    required String status,
    required int dasarMs,
    required int lokalMs,
  });
}
