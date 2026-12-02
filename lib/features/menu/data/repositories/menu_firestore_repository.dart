import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/core/firebase/safe_firebase_call.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source.dart';
import 'package:eatik_app/features/menu/data/models/menu_document.dart';
import 'package:eatik_app/features/menu/domain/entities/menu.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_repository.dart';

class MenuFirestoreRepository implements MenuRepository {
  const MenuFirestoreRepository(this._dataSource);

  final MenuFirestoreDataSource _dataSource;

  List<Menu> _saring(List<MenuDocument> dokumen, String? nama) {
    // Firestore tidak punya pencarian "mengandung", jadi dilakukan di sini.
    final kataKunci = nama?.trim().toLowerCase() ?? '';
    return dokumen
        .map((doc) => doc.toEntity())
        .where((menu) => menu.nama.toLowerCase().contains(kataKunci))
        .toList();
  }

  @override
  Future<Result<List<Menu>>> getMenus({String? nama, KategoriMenu? kategori}) {
    return safeFirebaseCall(() async {
      final dokumen = await _dataSource.fetchMenus(kategori: kategori?.name);
      return _saring(dokumen, nama);
    });
  }

  @override
  Stream<Result<List<Menu>>> watchMenus({
    String? nama,
    KategoriMenu? kategori,
    int batas = 20,
  }) {
    final sumber = _dataSource
        .watchMenus(kategori: kategori?.name, batas: batas)
        .map((dokumen) => _saring(dokumen, nama));
    return safeFirebaseStream(sumber);
  }

  @override
  Future<Result<Menu>> addMenu({
    required String nama,
    required double harga,
    required KategoriMenu kategori,
    required StatusMenu status,
    String? deskripsi,
  }) {
    return safeFirebaseCall(() async {
      final dibuat = await _dataSource.createMenu(
        MenuDocument(
          id: '',
          nama: nama,
          harga: harga,
          deskripsi: deskripsi,
          kategori: kategori.name,
          status: status.name,
        ),
      );
      return dibuat.toEntity();
    });
  }

  @override
  Future<Result<void>> deleteMenu(String id) {
    return safeFirebaseCall(() => _dataSource.deleteMenu(id));
  }

  @override
  Future<Result<void>> toggleStatus(String id) {
    return safeFirebaseCall(() => _dataSource.toggleStatus(id));
  }

  @override
  Future<Result<void>> setAllStatus(StatusMenu status) {
    return safeFirebaseCall(() => _dataSource.setAllStatus(status.name));
  }

  @override
  Future<Result<void>> recordSale(String id) {
    return safeFirebaseCall(() => _dataSource.recordSale(id));
  }
}
