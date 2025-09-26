import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

import 'firebase_options.dart';

/// Firebase 초기화 및 설정 담당
class FirebaseConfig {
  /// Firebase Core 초기화
  static Future<void> initialize() async {
    try {
      // Firebase Core 초기화
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      debugPrint('🔥 Firebase initialized successfully');

      await _initializeCrashlytics();
    } catch (e) {
      debugPrint('❌ Firebase initialization failed: $e');
      rethrow;
    }
  }

  /// Crashlytics 초기화 및 에러 핸들링 설정
  static Future<void> _initializeCrashlytics() async {
    try {
      // 어떤 환경에서도 Crashlytics 활성화
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
      debugPrint('🚨 Crashlytics enabled for production');

      // Flutter 에러 핸들링
      FlutterError.onError = (errorDetails) {
        debugPrint('🚨 Flutter Fatal Error: ${errorDetails.exception}');
        FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
      };

      // Dart 런타임 에러 핸들링
      PlatformDispatcher.instance.onError = (error, stack) {
        debugPrint('🚨 Dart Runtime Error: $error');
        FirebaseCrashlytics.instance.recordError(
          error,
          stack,
          fatal: true,
          information: ['Unhandled Dart error in production'],
        );
        return true;
      };

      debugPrint('🔥 Crashlytics error handling configured');
    } catch (e) {
      debugPrint('❌ Failed to initialize Crashlytics: $e');
    }
  }
}
