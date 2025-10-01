import 'dart:developer';
import 'package:eazifly/app.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/fire_base_helper/firebase_notifiction.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quick_log/quick_log.dart';
import 'package:requests_inspector/requests_inspector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Logger logger = const Logger("Main Logger");
  await ServiceLocator().init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await GetStorage.init();
  await TokenUtil.loadTokenToMemory();
  await NotificationService.instance.initialize();
  logger.debug(
    "this is FCMToken ${await NotificationService.instance.getFcmToken()}",
  );
  logger.debug(
    "this is storaged FCMToken ${GetStorage().read(StorageEnum.fcmToken.name)}",
  );
  NotificationService.instance.setupFlutterNotifications();
  // Global crash reporting
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  runApp(
    const RequestsInspector(
      enabled: kDebugMode,
      hideInspectorBanner: true,
      showInspectorOn: ShowInspectorOn.LongPress,
      child: MyApp(),
    ),
  );

  WidgetsBinding.instance.addPostFrameCallback((_) {
    log("try to handle notification tap from main");
    NotificationService.instance.checkPendingNotifications();
  });
}
