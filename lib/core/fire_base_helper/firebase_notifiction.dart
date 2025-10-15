import 'dart:convert';
import 'dart:developer';

import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/routes/router.dart';
import 'package:eazifly/domain/entities/get_latest_notifications_entities.dart';
import 'package:eazifly/firebase_options.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_storage/get_storage.dart';

class NotificationConstants {
  static const String highImportanceChannelId = 'high_importance_channel';
  static const String highImportanceChannelName =
      'High Importance Notifications';
  static const String highImportanceChannelDescription =
      'This channel is used for important notifications.';
  static const String androidIcon = '@mipmap/ic_launcher';
  static const String chatNotificationType = 'chat';
  static const String reportNotificationType = 'report';
  static const String chatIdKey = 'chat_id';
  static const String typeKey = 'type';
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
  await NotificationService.instance.setupFlutterNotifications();
  await NotificationService.instance.showNotification(message);
}

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  bool _isFlutterLocalNotificationsInitialized = false;
  late FirebaseMessaging _messaging;

  HomeNotificationCubit? _notificationCubit;

  void setCubit(HomeNotificationCubit cubit) {
    _notificationCubit = cubit;
  }

  ChatsCubit? _chatsCubit;
  Future<void> initializeFirebase() async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    _messaging = FirebaseMessaging.instance;
  }

  Future<String?> getFcmToken() async {
    String? token = '';
    try {
      token = await _messaging.getToken();
      await _saveFcmTokenToStorage(token);
    } catch (error) {
      log(error.toString());
    }
    return token;
  }

  /// Main initialization method
  Future<void> initialize() async {
    await initializeFirebase();

    // ✅ الحل: تسجيل الـ handler مرة واحدة بس
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    final permissionSettings = await _requestNotificationPermission();

    if (_areNotificationsEnabled(permissionSettings)) {
      await _setupMessageHandlers();
      await getFcmToken();
    } else {
      log('Notification permissions not granted - skipping setup');
    }
  }

  /// Request notification permissions from user
  Future<NotificationSettings> _requestNotificationPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
      announcement: false,
      carPlay: false,
      criticalAlert: false,
    );

    log('Notification permission status: ${settings.authorizationStatus}');

    switch (settings.authorizationStatus) {
      case AuthorizationStatus.authorized:
        log('User granted notification permissions');
        break;
      case AuthorizationStatus.denied:
        log('User denied notification permissions');
        break;
      case AuthorizationStatus.notDetermined:
        log('User has not determined notification permissions');
        break;
      case AuthorizationStatus.provisional:
        log('User granted provisional notification permissions');
        break;
    }

    return settings;
  }

  /// Setup Flutter local notifications
  Future<void> setupFlutterNotifications() async {
    if (_isFlutterLocalNotificationsInitialized) {
      return;
    }

    await _createAndroidNotificationChannel();
    await _initializeLocalNotifications();
    _isFlutterLocalNotificationsInitialized = true;
  }

  /// Display notification to user
  Future<void> showNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (_shouldShowNotification(notification, android)) {
      await _displayLocalNotification(notification!, message);
    }
  }

  /// Setup message handlers for different app states
  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);
    await _handleInitialMessage();
  }

  /// Handle messages when app is in foreground
  void _handleForegroundMessage(RemoteMessage message) {
    _logNotificationData(message);
    showNotification(message);
    _processChatNotification(message);
    _processGeneralNotification(message);
  }

  /// Handle messages when app is opened from background
  void _handleBackgroundMessage(RemoteMessage message) {
    if (_isChatNotification(message)) {
      _navigateToChatScreen(message);
    } else if (_isReportNotification(message)) {
      // _navigateToCrateReportScreen(message);
    }
  }

  // Private helper methods

  Future<void> _saveFcmTokenToStorage(String? token) async {
    await GetStorage().write(StorageEnum.fcmToken.name, token);
  }

  Future<void> _createAndroidNotificationChannel() async {
    const channel = AndroidNotificationChannel(
      NotificationConstants.highImportanceChannelId,
      NotificationConstants.highImportanceChannelName,
      description: NotificationConstants.highImportanceChannelDescription,
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  Future<void> _initializeLocalNotifications() async {
    const initializationSettingsAndroid = AndroidInitializationSettings(
      NotificationConstants.androidIcon,
    );

    final initializationSettingsDarwin = DarwinInitializationSettings();

    final initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  bool _shouldShowNotification(
    RemoteNotification? notification,
    AndroidNotification? android,
  ) {
    return notification != null && android != null;
  }

  Future<void> _displayLocalNotification(
    RemoteNotification notification,
    RemoteMessage message,
  ) async {
    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      _buildNotificationDetails(),
      payload: message.data.toString(),
    );
  }

  NotificationDetails _buildNotificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationConstants.highImportanceChannelId,
        NotificationConstants.highImportanceChannelName,
        channelDescription:
            NotificationConstants.highImportanceChannelDescription,
        importance: Importance.high,
        priority: Priority.high,
        icon: NotificationConstants.androidIcon,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );
  }

  void _logNotificationData(RemoteMessage message) {
    log("this is notification${message.data.toString()}");
    log("${message.data[NotificationConstants.typeKey]}");
    log("${message.data[NotificationConstants.chatIdKey]}");
    log("${message.data[NotificationConstants.chatIdKey] is String}");
  }

  void _processChatNotification(RemoteMessage message) {
    if (_isChatNotification(message)) {
      log("Get message From Notif Service");
      final chatId = message.data[NotificationConstants.chatIdKey];
      log("id in notif ${message.data[NotificationConstants.chatIdKey]}");
      _chatsCubit?.hasMore = true;
      _chatsCubit?.getMessages(
        chatId: chatId,
        isInitial: true,
        showLoader: false,
      );
    }
  }

  void _processGeneralNotification(RemoteMessage message) {
    final notification = GetLatestNotificationDatumEntities(
      id: DateTime.now().millisecondsSinceEpoch,
      title: message.notification?.title ?? '',
      message: message.notification?.body ?? '',
      read: false,
      type: message.data['type'] ?? 'info',
    );

    _notificationCubit?.addRealTimeNotification(notification);
  }

  bool _isChatNotification(RemoteMessage message) {
    return message.data[NotificationConstants.typeKey] ==
        NotificationConstants.chatNotificationType;
  }

  bool _isReportNotification(RemoteMessage message) {
    return message.data[NotificationConstants.typeKey] ==
        NotificationConstants.reportNotificationType;
  }

  bool _areNotificationsEnabled(NotificationSettings settings) {
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  RemoteMessage? _pendingNotification;

  void setChatsCubit(ChatsCubit cubit) {
    _chatsCubit = cubit;
    _handlePendingNotification();
  }

  void _handlePendingNotification() {
    if (_pendingNotification != null) {
      log("Pending notification exists: ${_pendingNotification!.data}");
      if (_chatsCubit == null) {
        log("ChatsCubit is null, cannot process notification");
      }
      if (navKey.currentState == null) {
        log("navKey.currentState is null, cannot navigate");
      }
      if (_chatsCubit != null && navKey.currentState != null) {
        log("Processing pending notification");
        _handleBackgroundMessage(_pendingNotification!);
        _pendingNotification = null;
      } else {
        log("Cannot process notification yet, will retry");
      }
    } else {
      log("No pending notification");
    }
  }


  Future<void> _handleInitialMessage() async {
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      log("Got initial message from terminated state");
      _pendingNotification = initialMessage;
      _handlePendingNotification();
    }
  }

  void _navigateToChatScreen(RemoteMessage message) async {
    final String chatId = message.data[NotificationConstants.chatIdKey];
    log("from firebase service chat id is => $chatId");

    if (navKey.currentState == null) {
      log("Navigation key not ready yet, storing notification");
      _pendingNotification = message;
      return;
    }

    log("navigating to chat screen");
    await _chatsCubit?.getOldChats();
    _chatsCubit?.fillCurrentStudent(int.tryParse(chatId) ?? 0);
    navKey.currentState?.pushNamed(
      RoutePaths.dmViewPath,
      arguments: {"chatId": chatId},
    );
  }

  // void _navigateToCreateReportScreen(RemoteMessage message) {
  //   final String chatId = message.data[NotificationConstants.chatIdKey];
  //   log("from firebase service chat id is => $chatId");
  //
  //   if (navKey.currentState == null) {
  //     log("Navigation key not ready yet, storing notification");
  //     _pendingNotification = message;
  //     return;
  //   }
  //
  //   log("navigating to chat screen");
  //   _chatsCubit?.fillCurrentStudent(int.tryParse(chatId) ?? 0);
  //   navKey.currentState?.pushNamed(
  //     RoutePaths.dmViewPath,
  //     arguments: {"chatId": chatId},
  //   );
  // }

  void checkPendingNotifications() {
    if (_pendingNotification == null) {
      log("No pending notifications to process");
      return;
    }

    log("Checking pending notification: ${_pendingNotification!.data}");
    _handlePendingNotification();

    if (_pendingNotification != null) {
      log("Retrying pending notification after delay");
      Future.delayed(Duration(milliseconds: 500), () {
        checkPendingNotifications();
      });
    }
  }
  void _onNotificationTapped(NotificationResponse details) {
    log("Notification tapped with payload: ${details.payload}");
    if (details.payload != null) {
      try {
        final Map<String, dynamic> data = jsonDecode(details.payload!);
        if (data[NotificationConstants.typeKey] == NotificationConstants.chatNotificationType) {
          final String chatId = data[NotificationConstants.chatIdKey];
          log("Chat notification tapped with chatId: $chatId");
          if (navKey.currentState != null && _chatsCubit != null) {
            log("Navigating to chat screen from notification tap");
            _chatsCubit!.fillCurrentStudent(int.tryParse(chatId) ?? 0);
            navKey.currentState!.pushNamed(
              RoutePaths.dmViewPath,
              arguments: {"chatId": chatId},
            );
          } else {
            log("Cannot navigate: navKey or ChatsCubit not ready, storing notification");
            _pendingNotification = RemoteMessage(data: data);
            checkPendingNotifications();
          }
        }
      } catch (e) {
        log("Error processing notification payload: $e");
      }
    }
  }
}
