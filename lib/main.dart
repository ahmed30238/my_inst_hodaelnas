import 'dart:developer';

import 'package:eazifly/app.dart';
import 'package:eazifly/core/fire_base_helper/init.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quick_log/quick_log.dart';
import 'package:requests_inspector/requests_inspector.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // لو فيه إشعار وصلك في الخلفية
  log('🔕 Background Notification: ${message.notification?.title}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Logger logger = const Logger("Main Logger");
  await ServiceLocator().init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await GetStorage.init();
  await TokenUtil.loadTokenToMemory();
  await NotificationHelper.instance.initializeFirebase();
  await NotificationHelper.instance.getFcmToken();
  logger.debug("this is FCMToken ${await NotificationHelper.instance.getFcmToken()}");

  //! onForeground notification
  FirebaseMessaging.onMessage.listen((event) {
    logger.debug("This is notification ${event.data}");
  });
  //! onNotification Clicked notification
  FirebaseMessaging.onMessageOpenedApp.listen((event) {
    logger.debug("This is notification ${event.data.toString()}");
  });
  //! onBackgroundNotification
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(
    const RequestsInspector(
      enabled: kDebugMode,
      hideInspectorBanner: true, //kReleaseMode,
      showInspectorOn: ShowInspectorOn.LongPress,
      child: MyApp(),
    ),
  );
}
