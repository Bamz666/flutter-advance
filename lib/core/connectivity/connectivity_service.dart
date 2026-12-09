import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  const ConnectivityService(this._connectivity);

  final Connectivity _connectivity;

  Future<bool> get sedangOnline async {
    return _adaKoneksi(await _connectivity.checkConnectivity());
  }

  /// Mengeluarkan true/false setiap kali status koneksi berubah.
  Stream<bool> get perubahan {
    return _connectivity.onConnectivityChanged.map(_adaKoneksi);
  }

  bool _adaKoneksi(List<ConnectivityResult> hasil) {
    return hasil.any((jenis) => jenis != ConnectivityResult.none);
  }
}
