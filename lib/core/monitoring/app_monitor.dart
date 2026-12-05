abstract interface class AppMonitor {
  /// Mencatat event analitik, sekaligus menjadi jejak log untuk Crashlytics.
  Future<void> logEvent(String nama, {Map<String, Object>? parameter});

  /// Mencatat pesan jejak (breadcrumb) yang menempel pada laporan berikutnya.
  Future<void> catat(String pesan);

  /// Merekam error. [fatal] false berarti non-fatal.
  Future<void> rekamError(
    Object error,
    StackTrace stackTrace, {
    bool fatal = false,
    String? alasan,
  });

  /// Mengaitkan data dengan pengguna. Null menghapus kaitan.
  Future<void> setUser(String? uid);

  Future<void> setKunci(String kunci, Object nilai);

  /// Hanya untuk pengujian: memicu crash fatal.
  void picuCrash();
}
