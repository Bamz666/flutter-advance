import 'package:equatable/equatable.dart';

class SyncSummary extends Equatable {
  const SyncSummary({
    this.diterima = 0,
    this.terkirim = 0,
    this.konflik = 0,
    this.gagal = 0,
  });

  /// Jumlah menu yang diterima dari server.
  final int diterima;

  /// Jumlah perubahan lokal yang berhasil dikirim.
  final int terkirim;

  /// Jumlah konflik yang diselesaikan.
  final int konflik;

  /// Jumlah perubahan yang gagal dikirim dan akan dicoba lagi.
  final int gagal;

  @override
  List<Object?> get props => [diterima, terkirim, konflik, gagal];
}
