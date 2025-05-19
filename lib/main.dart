import 'package:eazifly/app.dart';
import 'package:eazifly/core/fire_base_helper/firebase_notifiction.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_cubit.dart';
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
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await GetStorage.init();
  await TokenUtil.loadTokenToMemory();
  var notificationCubit = HomeNotificationCubit(
    getLatestNotificationsUsecase: sl(),
    readNotificationUsecase: sl(),
  ); // حط اليوزكيس بتاعك هنا

  NotificationService.instance.setCubit(notificationCubit);
  await NotificationService.instance.initialize();
  // await NotificationService.instance.getFcmToken();
  logger.debug(
      "this is FCMToken ${await NotificationService.instance.getFcmToken()}");
  NotificationService.instance.setupFlutterNotifications();
  // Global crash reporting
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  runApp(
    RequestsInspector(
      enabled: kDebugMode,
      hideInspectorBanner: true, //kReleaseMode,
      showInspectorOn: ShowInspectorOn.LongPress,
      child: MyApp(
        homeNotificationCubit: notificationCubit,
      ),
    ),
  );
}
