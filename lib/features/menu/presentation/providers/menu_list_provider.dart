import 'dart:async';

import 'package:eatik_app/core/di/firebase_dependencies.dart';
import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:eatik_app/features/menu/di/menu_dependencies.dart';
import 'package:eatik_app/features/menu/domain/entities/menu.dart';
import 'package:eatik_app/features/menu/presentation/providers/menu_batas_provider.dart';
import 'package:eatik_app/features/menu/presentation/providers/menu_filter_provider.dart';
import 'package:eatik_app/features/menu/presentation/providers/sync_provider.dart';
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

  /// Tarik-untuk-memuat: menyinkronkan data lokal dengan server.
  Future<void> muatUlang() async {
    await ref.read(syncProvider.notifier).sinkronkan();
  }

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
    return _selesai(hasil, 'tambah_menu', {'kategori': kategori.name});
  }

  Future<Failure?> hapus(String id) async {
    final hasil = await ref.read(deleteMenuProvider)(id);
    return _selesai(hasil, 'hapus_menu');
  }

  Future<Failure?> ubahStatus(String id) async {
    final hasil = await ref.read(toggleMenuStatusProvider)(id);
    return _selesai(hasil, 'ubah_status_menu');
  }

  Future<Failure?> tandaiSemua(StatusMenu status) async {
    final hasil = await ref.read(setAllMenuStatusProvider)(status);
    return _selesai(hasil, 'tandai_semua_menu', {'status': status.name});
  }

  Future<Failure?> catatPenjualan(String id) async {
    final hasil = await ref.read(recordSaleProvider)(id);
    return _selesai(hasil, 'catat_penjualan');
  }

  /// Mencatat event bila berhasil, atau jejak log bila gagal.
  Failure? _selesai<T>(
    Result<T> hasil,
    String event, [
    Map<String, Object>? parameter,
  ]) {
    switch (hasil) {
      case Success():
        if (ref.mounted) {
          unawaited(
            ref.read(appMonitorProvider).logEvent(event, parameter: parameter),
          );
          // Perubahan sudah tersimpan lokal; kirim ke server bila online.
          // (catat_penjualan sudah langsung ke server dan menarik datanya sendiri.)
          if (event != 'catat_penjualan') {
            unawaited(ref.read(syncProvider.notifier).sinkronkan());
          }
        }
        return null;
      case Failed(:final failure):
        if (ref.mounted) {
          final pesan = failure.message;
          unawaited(ref.read(appMonitorProvider).catat('Gagal $event: $pesan'));
        }
        return failure;
    }
  }
}

final menuListProvider =
    StreamNotifierProvider.autoDispose<MenuListNotifier, List<Menu>>(
      MenuListNotifier.new,
    );
