import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/domain/entities/menu.dart';

abstract interface class MenuRepository {
  Future<Result<List<Menu>>> getMenus({String? nama, KategoriMenu? kategori});

  /// Mengalirkan daftar menu secara realtime.
  Stream<Result<List<Menu>>> watchMenus({
    String? nama,
    KategoriMenu? kategori,
    int batas = 20,
  });

  Future<Result<Menu>> addMenu({
    required String nama,
    required double harga,
    required KategoriMenu kategori,
    required StatusMenu status,
    String? deskripsi,
  });

  Future<Result<void>> deleteMenu(String id);

  /// Membalik status tersedia/habis berdasarkan nilai yang tersimpan.
  Future<Result<void>> toggleStatus(String id);

  /// Mengubah status seluruh menu sekaligus.
  Future<Result<void>> setAllStatus(StatusMenu status);

  /// Menambah jumlah terjual sebanyak satu.
  Future<Result<void>> recordSale(String id);
}
