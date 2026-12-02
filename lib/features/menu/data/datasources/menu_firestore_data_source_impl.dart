import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source.dart';
import 'package:eatik_app/features/menu/data/models/menu_document.dart';

class MenuFirestoreDataSourceImpl implements MenuFirestoreDataSource {
  const MenuFirestoreDataSourceImpl(this._firestore, this._uid);

  final FirebaseFirestore _firestore;
  final String? _uid;

  /// Koleksi bertipe: users/{uid}/menus.
  CollectionReference<MenuDocument> get _menus {
    final uid = _uid;
    if (uid == null) {
      throw FirebaseException(
        plugin: 'eatik',
        code: 'unauthenticated',
        message: 'Pengguna belum masuk.',
      );
    }

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('menus')
        .withConverter<MenuDocument>(
          fromFirestore: MenuDocument.fromFirestore,
          toFirestore: (menu, options) => menu.toFirestore(),
        );
  }

  @override
  Future<List<MenuDocument>> fetchMenus({String? kategori}) async {
    Query<MenuDocument> query = _menus;
    if (kategori != null) {
      query = query.where('kategori', isEqualTo: kategori);
    }

    final snapshot = await query.orderBy('nama').get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  @override
  Future<MenuDocument> createMenu(MenuDocument menu) async {
    final referensi = await _menus.add(menu);
    return menu.withId(referensi.id);
  }

  @override
  Future<void> deleteMenu(String id) async {
    await _menus.doc(id).delete();
  }
}
