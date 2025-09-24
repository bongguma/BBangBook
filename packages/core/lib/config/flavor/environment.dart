import '../enum/flavor/flavor.dart';

/// 앱의 환경 설정을 관리하는 클래스
class Environment {
  /// Private 생성자들
  Environment._dev()
      : flavor = Flavor.dev,
        baseUrl = 'https://dev-api.example.com';

  Environment._prod()
      : flavor = Flavor.prod,
        baseUrl = 'https://api.example.com';

  factory Environment.fromFlavor(String? flavor) {
    final env = Flavor.fromString(flavor);

    switch (env) {
      case Flavor.dev:
        instance = Environment._dev();
        break;
      case Flavor.prod:
        instance = Environment._prod();
        break;
    }

    return instance;
  }

  /// Singleton 인스턴스
  static late final Environment instance;

  /// 현재 환경 flavor
  final Flavor flavor;

  /// API 베이스 URL
  final String baseUrl;

  /// 현재 환경이 개발 환경인지 확인
  bool get isDev => flavor == Flavor.dev;
}
