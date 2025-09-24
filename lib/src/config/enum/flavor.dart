/// 환경 Flavor를 나타내는 Enum
enum Flavor {
  dev('dev'),
  prod('prod');

  const Flavor(this.value);

  final String value;

  static Flavor fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'dev':
        return Flavor.dev;
      case 'prod':
        return Flavor.prod;
      default:
        return Flavor.dev;
    }
  }
}
