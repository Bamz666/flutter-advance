import 'package:equatable/equatable.dart';

enum KategoriMenu { makanan, minuman }

enum StatusMenu { tersedia, habis }

class Menu extends Equatable {
  const Menu({
    required this.id,
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.status,
    this.deskripsi,
    this.foto,
    this.terjual = 0,
    this.dibuatPada,
    this.tertunda = false,
  });

  final String id;
  final String nama;
  final double harga;
  final String? deskripsi;
  final KategoriMenu kategori;
  final String? foto;
  final StatusMenu status;
  final int terjual;
  final DateTime? dibuatPada;

  /// True bila ada perubahan lokal yang belum terkirim ke server.
  final bool tertunda;

  bool get tersedia => status == StatusMenu.tersedia;

  @override
  List<Object?> get props => [
    id,
    nama,
    harga,
    deskripsi,
    kategori,
    foto,
    status,
    terjual,
    dibuatPada,
    tertunda,
  ];
}
