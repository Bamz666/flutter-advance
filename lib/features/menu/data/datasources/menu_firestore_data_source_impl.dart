import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eatik_app/features/menu/data/datasources/menu_firestore_data_source.dart';
import 'package:eatik_app/features/menu/data/models/menu_document.dart';

class MenuFirestoreDataSourceImpl implements MenuFirestoreDataSource {
  const MenuFirestoreDataSourceImpl(this._firestore, this._uid);

  final FirebaseFirestore _firestore;
  final String? _uid;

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

  Query<MenuDocument> _query(String? kategori) {
    Query<MenuDocument> query = _menus;
    if (kategori != null) {
      query = query.where('kategori', isEqualTo: kategori);
    }
    return query.orderBy('nama');
  }

  @override
  Future<List<MenuDocument>> fetchMenus({String? kategori}) async {
    final snapshot = await _query(kategori).get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  /// Realtime: setiap perubahan pada query ini dikirim sebagai event baru.
  @override
  Stream<List<MenuDocument>> watchMenus({
    String? kategori,
    required int batas,
  }) async* {
    yield* _query(kategori)
        .limit(batas)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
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

  /// Transaction: membaca status tersimpan, lalu menulis kebalikannya.
  @override
  Future<void> toggleStatus(String id) async {
    final dokumen = _menus.doc(id);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(dokumen);
      final menu = snapshot.data();
      if (menu == null) {
        throw FirebaseException(
          plugin: 'eatik',
          code: 'not-found',
          message: 'Menu tidak ditemukan.',
        );
      }

      final baru = menu.status == 'habis' ? 'tersedia' : 'habis';
      transaction.update(dokumen, {'status': baru});
    });
  }

  /// WriteBatch: semua perubahan berhasil bersama, atau gagal bersama.
  @override
  Future<void> setAllStatus(String status) async {
    final snapshot = await _menus.get();
    final batch = _firestore.batch();

    for (final doc in snapshot.docs) {
      batch.update(doc.reference, {'status': status});
    }
    await batch.commit();
  }

  /// increment: penambahan atomik di server.
  @override
  Future<void> recordSale(String id) async {
    await _menus.doc(id).update({'terjual': FieldValue.increment(1)});
  }
}
