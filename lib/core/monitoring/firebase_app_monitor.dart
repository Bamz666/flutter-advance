import 'package:eatik_app/core/monitoring/app_monitor.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class FirebaseAppMonitor implements AppMonitor {
  const FirebaseAppMonitor(this._analytics, this._crashlytics);

  final FirebaseAnalytics _analytics;
  final FirebaseCrashlytics _crashlytics;

  @override
  Future<void> logEvent(String nama, {Map<String, Object>? parameter}) async {
    await _analytics.logEvent(name: nama, parameters: parameter);
    await _crashlytics.log('event: $nama');
  }

  @override
  Future<void> catat(String pesan) => _crashlytics.log(pesan);

  @override
  Future<void> rekamError(
    Object error,
    StackTrace stackTrace, {
    bool fatal = false,
    String? alasan,
  }) {
    return _crashlytics.recordError(
      error,
      stackTrace,
      fatal: fatal,
      reason: alasan,
    );
  }

  @override
  Future<void> setUser(String? uid) async {
    await _analytics.setUserId(id: uid);
    await _crashlytics.setUserIdentifier(uid ?? '');
  }

  @override
  Future<void> setKunci(String kunci, Object nilai) {
    return _crashlytics.setCustomKey(kunci, nilai);
  }

  @override
  void picuCrash() => _crashlytics.crash();
}
