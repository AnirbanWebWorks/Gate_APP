import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class FirebaseBootstrap {
  static bool initialized = false;

  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
      await FirebaseAnalytics.instance.logAppOpen();
      if (!kIsWeb) {
        await FirebaseMessaging.instance.requestPermission();
      }
      initialized = true;
    } catch (_) {
      initialized = false;
    }
  }
}
