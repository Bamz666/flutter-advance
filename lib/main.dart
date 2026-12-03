import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eatik_app/app/app.dart';
import 'package:eatik_app/core/config/app_config.dart';
import 'package:eatik_app/core/notifications/background_handler.dart';
import 'package:eatik_app/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Handler untuk pesan yang tiba saat aplikasi tidak berjalan.
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  if (AppConfig.useEmulator) {
    await FirebaseAuth.instance.useAuthEmulator(AppConfig.emulatorHost, 9099);
    FirebaseFirestore.instance.useFirestoreEmulator(
      AppConfig.emulatorHost,
      8081,
    );
  }

  runApp(
    ProviderScope(retry: (retryCount, error) => null, child: const EatikApp()),
  );
}
