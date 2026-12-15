import 'package:eatik_app/features/menu/data/local/menu_database.dart';
import 'package:eatik_app/features/menu/data/models/menu_document.dart';

extension MenuRowMapper on MenuRow {
  MenuDocument toDocument() {
    return MenuDocument(
      id: id,
      nama: nama,
      harga: harga,
      deskripsi: deskripsi,
      kategori: kategori,
      status: status,
      terjual: terjual,
      dibuatPada: _waktu(dibuatPada),
      diperbaruiPada: _waktu(diperbaruiPada),
    );
  }
}

DateTime? _waktu(int? milidetik) {
  return milidetik == null
      ? null
      : DateTime.fromMillisecondsSinceEpoch(milidetik);
}
