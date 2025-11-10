class AppConfig {
  final String apiBaseUrl;
  final String appName;
  final bool isProduction;

  AppConfig({
    required this.apiBaseUrl,
    required this.appName,
    required this.isProduction,
  });

  static late AppConfig instance;
}
