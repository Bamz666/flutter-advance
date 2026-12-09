import 'dart:async';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eatik_app/app/app.dart';
import 'package:eatik_app/core/config/app_config.dart';
import 'package:eatik_app/core/notifications/background_handler.dart';
import 'package:eatik_app/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Database lokal kita (Drift) menjadi satu-satunya cache.
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: false,
  );

  _pasangPenangkapError();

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

/// Semua error yang lolos dari penanganan biasa dikirim ke Crashlytics.
void _pasangPenangkapError() {
  final crashlytics = FirebaseCrashlytics.instance;

  // 1. Error pada framework Flutter (misalnya saat membangun widget).
  FlutterError.onError = crashlytics.recordFlutterFatalError;

  // 2. Error asinkron di luar framework.
  PlatformDispatcher.instance.onError = (error, stack) {
    unawaited(crashlytics.recordError(error, stack, fatal: true));
    return true;
  };

  // Custom key yang menempel pada setiap laporan.
  unawaited(crashlytics.setCustomKey('env', AppConfig.env));
  unawaited(crashlytics.setCustomKey('backend', 'firestore'));
}
