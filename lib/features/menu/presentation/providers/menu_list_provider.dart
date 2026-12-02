import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/di/menu_dependencies.dart';
import 'package:eatik_app/features/menu/domain/entities/menu.dart';
import 'package:eatik_app/features/menu/presentation/providers/menu_batas_provider.dart';
import 'package:eatik_app/features/menu/presentation/providers/menu_filter_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MenuListNotifier extends StreamNotifier<List<Menu>> {
  @override
  Stream<List<Menu>> build() {
    final filter = ref.watch(menuFilterProvider);
    final batas = ref.watch(menuBatasProvider);
    final watchMenus = ref.watch(watchMenusProvider);

    return watchMenus(
      nama: filter.kataKunci,
      kategori: filter.kategori,
      batas: batas,
    ).map(
      (hasil) => switch (hasil) {
        Success(:final data) => data,
        Failed(:final failure) => throw failure,
      },
    );
  }

  /// Memulai ulang listener, misalnya setelah error.
  Future<void> muatUlang() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Kegagalan sudah tercermin pada state (AsyncError).
    }
  }

  // Setelah aksi berhasil, daftar diperbarui otomatis oleh listener realtime.

  Future<Failure?> tambah({
    required String nama,
    required double harga,
    required KategoriMenu kategori,
    required StatusMenu status,
    String? deskripsi,
  }) async {
    final hasil = await ref.read(addMenuProvider)(
      nama: nama,
      harga: harga,
      kategori: kategori,
      status: status,
      deskripsi: deskripsi,
    );
    return _gagal(hasil);
  }

  Future<Failure?> hapus(String id) async {
    return _gagal(await ref.read(deleteMenuProvider)(id));
  }

  Future<Failure?> ubahStatus(String id) async {
    return _gagal(await ref.read(toggleMenuStatusProvider)(id));
  }

  Future<Failure?> tandaiSemua(StatusMenu status) async {
    return _gagal(await ref.read(setAllMenuStatusProvider)(status));
  }

  Future<Failure?> catatPenjualan(String id) async {
    return _gagal(await ref.read(recordSaleProvider)(id));
  }

  Failure? _gagal<T>(Result<T> hasil) {
    return switch (hasil) {
      Success() => null,
      Failed(:final failure) => failure,
    };
  }
}

final menuListProvider =
    StreamNotifierProvider.autoDispose<MenuListNotifier, List<Menu>>(
      MenuListNotifier.new,
    );
