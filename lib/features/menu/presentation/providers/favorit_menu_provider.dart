import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritMenuNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  void toggle(String id) {
    final baru = {...state};
    if (!baru.remove(id)) baru.add(id);
    state = baru;
  }
}

final favoritMenuProvider = NotifierProvider<FavoritMenuNotifier, Set<String>>(
  FavoritMenuNotifier.new,
);
