/// Analytics 이벤트를 정의하기 위한 추상 클래스
abstract class AnalyticsEvent {
  const AnalyticsEvent();

  String get name;

  Map<String, Object>? get parameters => null;
}

/// 화면 조회 이벤트
class ScreenViewEvent extends AnalyticsEvent {
  final String screenName;

  const ScreenViewEvent(this.screenName);

  @override
  String get name => 'screen_view';

  @override
  Map<String, Object>? get parameters => {
        'screen_name': screenName,
      };
}
