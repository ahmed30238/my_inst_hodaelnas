import 'dart:convert';
import 'dart:developer';
import 'dart:io' show Platform;
import 'package:eazifly/core/enums/chat_types.dart';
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
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import 'package:permission_handler/permission_handler.dart';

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

Future<bool> requestExactAlarmPermission() async {
  if (Platform.isAndroid) {
    // Android 12 (API 31) وأعلى
    final status = await Permission.scheduleExactAlarm.status;

    if (status.isDenied) {
      log('⚠️ Exact alarm permission denied, requesting...');
      final result = await Permission.scheduleExactAlarm.request();

      if (result.isGranted) {
        log('✅ Exact alarm permission granted');
        return true;
      } else if (result.isPermanentlyDenied) {
        log('❌ Exact alarm permission permanently denied');
        // وجه اليوزر للإعدادات
        await openAppSettings();
        return false;
      } else {
        log('❌ Exact alarm permission denied');
        return false;
      }
    } else if (status.isGranted) {
      log('✅ Exact alarm permission already granted');
      return true;
    }
  }

  return true;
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

  Future<void> initialize() async {
    // Initialize timezone data
    tz_data.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Africa/Cairo'));

    await initializeFirebase();

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    final permissionSettings = await _requestNotificationPermission();

    if (_areNotificationsEnabled(permissionSettings)) {
      await requestExactAlarmPermission();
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

  void _handleForegroundMessage(RemoteMessage message) {
    _logNotificationData(message);
    showNotification(message);
    _processChatNotification(message);
    _processGeneralNotification(message);
  }

  void _handleBackgroundMessage(RemoteMessage message) {
    if (_isChatNotification(message)) {
      _navigateToChatScreen(message);
    } else if (_isReportNotification(message)) {
      // _navigateToCrateReportScreen(message);
    }
  }

  Future<void> _saveFcmTokenToStorage(String? token) async {
    await GetStorage().write(StorageEnum.fcmToken.name, token);
  }

  Future<void> _createAndroidNotificationChannel() async {
    // الـ channel الأصلي للـ Firebase
    const mainChannel = AndroidNotificationChannel(
      NotificationConstants.highImportanceChannelId,
      NotificationConstants.highImportanceChannelName,
      description: NotificationConstants.highImportanceChannelDescription,
      importance: Importance.high,
    );

    // channel جديد للـ sessions
    const sessionsChannel = AndroidNotificationChannel(
      'sessions_channel',
      'Session Notifications',
      description: 'تنبيهات مواعيد السيشنز',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    final plugin = _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await plugin?.createNotificationChannel(mainChannel);
    await plugin?.createNotificationChannel(sessionsChannel);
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
    return NotificationDetails(
      // امسح const من هنا
      android: AndroidNotificationDetails(
        NotificationConstants.highImportanceChannelId,
        NotificationConstants.highImportanceChannelName,
        channelDescription:
            NotificationConstants.highImportanceChannelDescription,
        importance: Importance.max,
        // غير من high لـ max
        priority: Priority.high,
        icon: NotificationConstants.androidIcon,
        playSound: true,
        // ضيف صوت
        enableVibration: true,
        // ضيف اهتزاز
        channelShowBadge: true,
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
    log("this is data ${message.data}");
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
      id: int.tryParse(message.data["notification_id"] ?? 0),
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
    await _chatsCubit?.getOldChats(specificChatType: ChatTypes.private);
    _chatsCubit?.fillCurrentStudent(int.tryParse(chatId) ?? 0);
    navKey.currentState?.pushNamed(
      RoutePaths.dmViewPath,
      arguments: {
        "chatId": chatId,
        "name": "${_chatsCubit?.currentStudent?.name}",
        "image": _chatsCubit?.currentStudent?.image,
      },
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
        if (data[NotificationConstants.typeKey] ==
            NotificationConstants.chatNotificationType) {
          final String chatId = data[NotificationConstants.chatIdKey];
          log("Chat notification tapped with chatId: $chatId");
          if (navKey.currentState != null && _chatsCubit != null) {
            log("Navigating to chat screen from notification tap");
            _chatsCubit!.fillCurrentStudent(int.tryParse(chatId) ?? 0);
            navKey.currentState!.pushNamed(
              RoutePaths.dmViewPath,
              arguments: {
                "chatId": chatId,
                "name": "${_chatsCubit?.currentStudent?.name}",
                "image": _chatsCubit?.currentStudent?.image,
              },
            );
          } else {
            log(
              "Cannot navigate: navKey or ChatsCubit not ready, storing notification",
            );
            _pendingNotification = RemoteMessage(data: data);
            checkPendingNotifications();
          }
        }
      } catch (e) {
        log("Error processing notification payload: $e");
      }
    }
  }

  /// Schedule a notification for a session 30 minutes before it starts
  Future<void> scheduleSessionNotification({
    required int sessionId,
    required DateTime sessionTime,
    required String sessionTitle,
    String? sessionDescription,
  }) async {
    final notificationTime = sessionTime.subtract(Duration(minutes: 53));
    final now = DateTime.now();

    log('🔔 Attempting to schedule notification:');
    log('   Session: $sessionTitle');
    log('   Session time: $sessionTime');
    log('   Notification time: $notificationTime');
    log('   Current time: $now');

    if (notificationTime.isBefore(now)) {
      log('⏭️ Notification time has passed, skipping');
      return;
    }

    if (!_isFlutterLocalNotificationsInitialized) {
      await setupFlutterNotifications();
    }

    try {
      // استخدم notification details خاصة للـ scheduled notifications
      final notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          'sessions_channel', // استخدم channel ID مختلف للسيشنز
          'Session Notifications',
          channelDescription: 'تنبيهات مواعيد السيشنز',
          importance: Importance.max,
          priority: Priority.high,
          icon: NotificationConstants.androidIcon,
          playSound: true,
          enableVibration: true,
          channelShowBadge: true,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      );

      await _localNotifications.zonedSchedule(
        sessionId,
        '🎓 عندك سيشن قريب!',
        'سيشن "$sessionTitle" هيبدأ بعد نص ساعة',
        tz.TZDateTime.from(notificationTime, tz.local),
        notificationDetails,

        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

      log('✅ Notification scheduled successfully for: $notificationTime');
    } catch (e) {
      log('❌ Error scheduling notification: $e');
      rethrow;
    }
  }

  Future<void> scheduleMultipleSessionNotifications(
    List<Map<String, dynamic>> sessions,
  ) async {
    for (var session in sessions) {
      await scheduleSessionNotification(
        sessionId: session['id'] as int,
        sessionTime: session['start_time'] as DateTime,
        sessionTitle: session['title'] as String,
        sessionDescription: session['description'] as String?,
      );
    }
  }

  Future<void> cancelSessionNotification(int sessionId) async {
    try {
      await _localNotifications.cancel(sessionId);
      log('Cancelled notification for session ID: $sessionId');
    } catch (e) {
      log('Error cancelling session notification: $e');
    }
  }

  Future<void> cancelAllSessionNotifications() async {
    try {
      await _localNotifications.cancelAll();
      log('Cancelled all scheduled notifications');
    } catch (e) {
      log('Error cancelling all notifications: $e');
    }
  }

  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _localNotifications.pendingNotificationRequests();
  }
}
