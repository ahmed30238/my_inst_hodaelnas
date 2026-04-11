import 'package:eazifly/app.dart';
import 'package:eazifly/core/config/production_config.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/fire_base_helper/notification_service.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quick_log/quick_log.dart';
import 'package:requests_inspector/requests_inspector.dart';

// import 'package:timezone/data/latest.dart' as tz;

import 'core/config/app_config.dart';
import 'core/routes/deep_link_route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Logger logger = const Logger("Main Logger");
  await ServiceLocator().init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
  ));
  await GetStorage.init();
  await TokenUtil.loadTokenToMemory();
  await NotificationService.instance.initialize();
  // tz.initializeTimeZones();

  logger.debug(
    "this is FCMToken ${await NotificationService.instance.getFcmToken()}",
  );
  logger.debug(
    "this is storage FCMToken ${GetStorage().read(StorageEnum.fcmToken.name)}",
  );
  await NotificationService.instance.setupFlutterNotifications();
  logger.debug("NotificationService initialized and setup completed");
  // Global crash reporting
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  AppConfig.instance = getProductionConfig();
  DeepLinkService.init();

  runApp(
    const RequestsInspector(
      enabled: kDebugMode,
      hideInspectorBanner: true,
      showInspectorOn: ShowInspectorOn.LongPress,
      child: MyApp(),
    ),
  );
}
