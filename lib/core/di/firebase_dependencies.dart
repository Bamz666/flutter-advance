import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eatik_app/core/monitoring/app_monitor.dart';
import 'package:eatik_app/core/monitoring/firebase_app_monitor.dart';
import 'package:eatik_app/core/notifications/notification_service.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final firebaseMessagingProvider = Provider<FirebaseMessaging>((ref) {
  return FirebaseMessaging.instance;
});

final localNotificationsProvider = Provider<FlutterLocalNotificationsPlugin>((
  ref,
) {
  return FlutterLocalNotificationsPlugin();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(
    ref.watch(firebaseMessagingProvider),
    ref.watch(localNotificationsProvider),
  );
});

/// Token FCM perangkat ini, untuk menguji pengiriman dari Console.
final fcmTokenProvider = FutureProvider.autoDispose<String?>((ref) {
  return ref.watch(notificationServiceProvider).ambilToken();
});

final firebaseAnalyticsProvider = Provider<FirebaseAnalytics>((ref) {
  return FirebaseAnalytics.instance;
});

final firebaseCrashlyticsProvider = Provider<FirebaseCrashlytics>((ref) {
  return FirebaseCrashlytics.instance;
});

/// Fitur hanya mengenal AppMonitor, bukan Firebase.
final appMonitorProvider = Provider<AppMonitor>((ref) {
  return FirebaseAppMonitor(
    ref.watch(firebaseAnalyticsProvider),
    ref.watch(firebaseCrashlyticsProvider),
  );
});
