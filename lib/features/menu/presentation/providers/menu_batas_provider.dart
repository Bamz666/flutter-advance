import 'package:flutter_riverpod/flutter_riverpod.dart';

class MenuBatasNotifier extends Notifier<int> {
  static const _langkah = 10;

  @override
  int build() => _langkah;

  void tambah() => state += _langkah;
}

final menuBatasProvider = NotifierProvider.autoDispose<MenuBatasNotifier, int>(
  MenuBatasNotifier.new,
);
