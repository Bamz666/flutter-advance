import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService(this._messaging, this._lokal);

  final FirebaseMessaging _messaging;
  final FlutterLocalNotificationsPlugin _lokal;

  static const _kanal = AndroidNotificationChannel(
    'eatik_default',
    'Notifikasi Eatik',
    description: 'Pemberitahuan umum dari Eatik',
    importance: Importance.high,
  );

  final List<StreamSubscription<RemoteMessage>> _langganan = [];
  bool _berjalan = false;

  /// Token unik perangkat ini. Dipakai pengirim untuk menyebut tujuan.
  Future<String?> ambilToken() => _messaging.getToken();

  Future<void> mulai({required void Function(String lokasi) onBuka}) async {
    if (_berjalan) return;
    _berjalan = true;

    // Android 13 ke atas: memunculkan dialog izin notifikasi.
    await _messaging.requestPermission();

    await _lokal.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      // Ketukan pada notifikasi yang ditampilkan kode kita (foreground).
      onDidReceiveNotificationResponse: (respons) {
        _buka(respons.payload, onBuka);
      },
    );

    await _lokal
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_kanal);

    // Foreground: FCM tidak menampilkan apa pun, jadi kita yang menampilkan.
    _langganan.add(FirebaseMessaging.onMessage.listen(_tampilkan));

    // Background: pengguna mengetuk notifikasi dari sistem.
    _langganan.add(
      FirebaseMessaging.onMessageOpenedApp.listen((pesan) {
        _buka(pesan.data['lokasi'] as String?, onBuka);
      }),
    );

    // Terminated: aplikasi dibuka oleh ketukan pada notifikasi.
    final awal = await _messaging.getInitialMessage();
    if (awal != null) _buka(awal.data['lokasi'] as String?, onBuka);
  }

  Future<void> berhenti() async {
    for (final langganan in _langganan) {
      await langganan.cancel();
    }
    _langganan.clear();
    _berjalan = false;
  }

  void _tampilkan(RemoteMessage pesan) {
    final notifikasi = pesan.notification;
    if (notifikasi == null) return;

    unawaited(
      _lokal.show(
        id: pesan.hashCode,
        title: notifikasi.title,
        body: notifikasi.body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _kanal.id,
            _kanal.name,
            channelDescription: _kanal.description,
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        payload: pesan.data['lokasi'] as String?,
      ),
    );
  }

  /// Hanya alamat internal (diawali '/') yang diterima.
  void _buka(String? lokasi, void Function(String lokasi) onBuka) {
    if (lokasi == null || !lokasi.startsWith('/')) return;
    onBuka(lokasi);
  }
}
