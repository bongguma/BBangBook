import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

import 'analytics_events.dart';

/// Analytics 이벤트 전송을 관리하는 서비스
class AnalyticsService {
  AnalyticsService._();

  /// Firebase Analytics 인스턴스 (직접 접근)
  static FirebaseAnalytics get _analytics => FirebaseAnalytics.instance;

  /// 이벤트 전송
  static Future<void> sendEvent(AnalyticsEvent event) async {
    try {
      await _analytics.logEvent(
        name: event.name,
        parameters: event.parameters,
      );

      debugPrint('📊 Event sent: ${event.name}');
    } catch (e) {
      debugPrint('❌ Failed to send analytics event: $e');
    }
  }
}
