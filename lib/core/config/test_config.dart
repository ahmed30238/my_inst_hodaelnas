import 'app_config.dart';

AppConfig getTestingConfig() {
  return AppConfig(
    apiBaseUrl:
        "https://api.hodaelnas.online/api", // TODO: replace with test link
    appName: 'هدى للناس معلم(تجريبي)',
    isProduction: false,
  );
}
