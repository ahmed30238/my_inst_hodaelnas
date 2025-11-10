import 'app_config.dart';

AppConfig getProductionConfig() {
  return AppConfig(
    apiBaseUrl: "https://api.hodaelnas.online/api",
    appName: "هدى للناس معلم",
    isProduction: true,
  );
}
