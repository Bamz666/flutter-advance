extension TanggalFormat on DateTime {
  /// Contoh: 27/11/2026 14:05
  String toTanggal() {
    final lokal = toLocal();
    String dua(int angka) => angka.toString().padLeft(2, '0');

    final tanggal = [
      dua(lokal.day),
      dua(lokal.month),
      lokal.year.toString(),
    ].join('/');
    final jam = [dua(lokal.hour), dua(lokal.minute)].join(':');

    return '$tanggal $jam';
  }
}
