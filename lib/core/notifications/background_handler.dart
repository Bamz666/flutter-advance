import 'package:eatik_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage pesan) async {
  // Handler berjalan di isolate terpisah, jadi Firebase harus diinisialisasi.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final id = pesan.messageId;
  debugPrint('Pesan diterima di latar belakang: $id');
}
