import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/domain/entities/menu.dart';
import 'package:eatik_app/features/menu/domain/repositories/menu_repository.dart';

/// Repository palsu yang selalu mengembalikan hasil yang ditentukan.
class FakeMenuRepository implements MenuRepository {
  const FakeMenuRepository(this.hasil);

  final Result<List<Menu>> hasil;

  @override
  Future<Result<List<Menu>>> getMenus({String? nama, KategoriMenu? kategori}) {
    return Future.value(hasil);
  }

  @override
  Future<Result<Menu>> addMenu({
    required String nama,
    required double harga,
    required KategoriMenu kategori,
    required StatusMenu status,
    String? deskripsi,
  }) {
    return Future.value(
      const Failed(UnknownFailure('Tidak didukung oleh fake.')),
    );
  }

  @override
  Future<Result<void>> deleteMenu(String id) {
    return Future.value(const Success<void>(null));
  }

  @override
  Stream<Result<List<Menu>>> watchMenus({
    String? nama,
    KategoriMenu? kategori,
    int batas = 20,
  }) {
    return Stream.value(hasil);
  }

  @override
  Future<Result<void>> toggleStatus(String id) => _tidakDidukung();

  @override
  Future<Result<void>> setAllStatus(StatusMenu status) => _tidakDidukung();

  @override
  Future<Result<void>> recordSale(String id) => _tidakDidukung();

  Future<Result<void>> _tidakDidukung() async {
    return const Failed(UnknownFailure('Tidak didukung oleh fake.'));
  }
}
