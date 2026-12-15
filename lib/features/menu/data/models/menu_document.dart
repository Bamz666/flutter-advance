import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eatik_app/features/menu/domain/entities/menu.dart';

class MenuDocument {
  const MenuDocument({
    required this.id,
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.status,
    this.deskripsi,
    this.terjual = 0,
    this.dibuatPada,
    this.diperbaruiPada,
  });

  factory MenuDocument.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data();
    if (data == null) throw const FormatException('Dokumen kosong.');

    return MenuDocument(
      id: snapshot.id,
      nama: data['nama'] as String,
      harga: (data['harga'] as num).toDouble(),
      deskripsi: data['deskripsi'] as String?,
      kategori: data['kategori'] as String,
      status: data['status'] as String,
      terjual: (data['terjual'] as num?)?.toInt() ?? 0,
      dibuatPada: (data['dibuatPada'] as Timestamp?)?.toDate(),
      diperbaruiPada: (data['diperbaruiPada'] as Timestamp?)?.toDate(),
    );
  }

  final String id;
  final String nama;
  final double harga;
  final String? deskripsi;
  final String kategori;
  final String status;
  final int terjual;
  final DateTime? dibuatPada;
  final DateTime? diperbaruiPada;

  /// Dipakai saat MEMBUAT dokumen baru.
  Map<String, Object?> toFirestore() {
    return {
      'nama': nama,
      'harga': harga,
      if (deskripsi != null) 'deskripsi': deskripsi,
      'kategori': kategori,
      'status': status,
      'terjual': terjual,
      'dibuatPada': FieldValue.serverTimestamp(),
      'diperbaruiPada': FieldValue.serverTimestamp(),
    };
  }

  MenuDocument withId(String idBaru) {
    return MenuDocument(
      id: idBaru,
      nama: nama,
      harga: harga,
      deskripsi: deskripsi,
      kategori: kategori,
      status: status,
      terjual: terjual,
      dibuatPada: dibuatPada,
      diperbaruiPada: diperbaruiPada,
    );
  }

  Menu toEntity({bool tertunda = false}) {
    return Menu(
      id: id,
      nama: nama,
      harga: harga,
      deskripsi: deskripsi,
      kategori: _urai(KategoriMenu.values, kategori),
      status: _urai(StatusMenu.values, status),
      terjual: terjual,
      dibuatPada: dibuatPada,
      tertunda: tertunda,
    );
  }
}

T _urai<T extends Enum>(List<T> nilai, String teks) {
  final hasil = nilai.asNameMap()[teks];
  if (hasil == null) throw FormatException('Nilai tidak dikenal: $teks');
  return hasil;
}
