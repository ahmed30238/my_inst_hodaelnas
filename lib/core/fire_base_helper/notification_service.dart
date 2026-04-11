import 'dart:convert';
import 'dart:developer';
import 'dart:io' show Platform;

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
  static const String highImportanceChannelName = 'High Importance Notifications';
  static const String highImportanceChannelDescription = 'This channel is used for important notifications.';
  static const String androidIcon = '@mipmap/ic_launcher';

  static const String chatNotificationType = 'chat';
  static const String reportNotificationType = 'report';
  static const String sessionNotificationType = 'session';
  static const String lectureNotificationType = 'lecture';

  static const String typeKey = 'type';
  static const String chatIdKey = 'chat_id';
  static const String sessionIdKey = 'session_id';
  static const String reportIdKey = 'report_id';
  static const String notificationIdKey = 'notification_id';
  static const String titleKey = 'title';
  static const String bodyKey = 'body';

  static const String otherUserIdKey = 'other_user_id';
  static const String otherUserNameKey = 'other_user_name';
  static const String otherUserAvatarKey = 'other_user_avatar';
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  log('[NotificationService] 🔄 Background handler triggered');
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    }
    await NotificationService.instance.setupFlutterNotifications();
    await NotificationService.instance.showNotification(message);
    log('[NotificationService] ✅ Background notification processed');
  } catch (e) {
    log('[NotificationService] ❌ Error in background handler: $e');
  }
}

Future<bool> requestExactAlarmPermission() async {
  if (Platform.isAndroid) {
    final status = await Permission.scheduleExactAlarm.status;
    if (status.isDenied) {
      log('⚠️ Exact alarm permission denied, requesting...');
      final result = await Permission.scheduleExactAlarm.request();
      if (result.isGranted) {
        log('✅ Exact alarm permission granted');
        return true;
      } else if (result.isPermanentlyDenied) {
        log('❌ Exact alarm permission permanently denied');
        await openAppSettings();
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

  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  bool _isFlutterLocalNotificationsInitialized = false;
  late FirebaseMessaging _messaging;
  bool _isInitialized = false;

  HomeNotificationCubit? _notificationCubit;
  ChatsCubit? _chatsCubit;

  RemoteMessage? _pendingMessage;
  bool _appLaunchedFromNotification = false;

  void setCubit(HomeNotificationCubit cubit) {
    _notificationCubit = cubit;
  }

  void setChatsCubit(ChatsCubit cubit) {
    _chatsCubit = cubit;
  }

  Future<void> initializeFirebase() async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    }
    _messaging = FirebaseMessaging.instance;
  }

  Future<String?> getFcmToken() async {
    String? token = '';
    try {
      token = await _messaging.getToken();
      await _saveFcmTokenToStorage(token);
    } catch (error) {
      log('[NotificationService] Error getting FCM token: $error');
    }
    return token;
  }

  Future<void> initialize() async {
    if (_isInitialized) {
      log('[NotificationService] Already initialized, skipping');
      return;
    }

    tz_data.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Africa/Cairo'));

    await initializeFirebase();

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    final permissionSettings = await _requestNotificationPermission();

    if (_areNotificationsEnabled(permissionSettings)) {
      await requestExactAlarmPermission();
      await _setupMessageHandlers();
      await getFcmToken();
      _isInitialized = true;
      log('[NotificationService] ✅ Initialization completed');
    } else {
      log('[NotificationService] ⚠️ Notification permissions not granted - skipping setup');
    }
  }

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

    log('[NotificationService] Permission status: ${settings.authorizationStatus}');
    return settings;
  }

  Future<void> setupFlutterNotifications() async {
    if (_isFlutterLocalNotificationsInitialized) return;

    await _createAndroidNotificationChannel();
    await _initializeLocalNotifications();
    _isFlutterLocalNotificationsInitialized = true;
  }

  Future<void> showNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (_shouldShowNotification(notification, android)) {
      await _displayLocalNotification(notification!, message);
    }
  }

  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);
    await _handleInitialMessage();
  }

  void _handleForegroundMessage(RemoteMessage message) {
    log('[NotificationService] 📱 Foreground message received');
    _logNotificationData(message);
    showNotification(message);
    _processChatNotification(message);
    _processGeneralNotification(message);
  }

  void _handleMessageOpenedApp(RemoteMessage message) {
    log('[NotificationService] 🔔 Message opened from background');
    _logNotificationData(message);
    _appLaunchedFromNotification = true;
    _handleNotificationNavigation(message);
  }

  Future<void> _handleInitialMessage() async {
    try {
      final initialMessage = await _messaging.getInitialMessage();
      if (initialMessage != null) {
        log('[NotificationService] 🚀 App launched from terminated state');
        log('[NotificationService] Initial message data: ${initialMessage.data}');
        _appLaunchedFromNotification = true;
        _handleNotificationNavigation(initialMessage);
      }
    } catch (e) {
      log('[NotificationService] ❌ Error getting initial message: $e');
    }
  }

  bool isAppLaunchedFromNotification() {
    return _appLaunchedFromNotification;
  }

  RemoteMessage? getPendingMessage() {
    return _pendingMessage;
  }

  void clearPendingNotification() {
    _appLaunchedFromNotification = false;
    _pendingMessage = null;
  }

  void _handleNotificationNavigation(RemoteMessage message) {
    final type = message.data[NotificationConstants.typeKey];
    log('[NotificationService] Navigating with type: $type');

    switch (type) {
      case NotificationConstants.chatNotificationType:
        _navigateToChatScreen(message);
        break;
      case NotificationConstants.sessionNotificationType:
      case NotificationConstants.lectureNotificationType:
        _navigateToLectureScreen(message);
        break;
      case NotificationConstants.reportNotificationType:
        _navigateToReportScreen(message);
        break;
      default:
        _navigateToNotificationsScreen();
    }
  }

  void _navigateToChatScreen(RemoteMessage message) {
    final String? chatIdStr = message.data[NotificationConstants.chatIdKey];
    if (chatIdStr == null) {
      log('[NotificationService] ⚠️ No chat_id in notification data');
      _navigateToNotificationsScreen();
      return;
    }

    final int chatId = int.tryParse(chatIdStr) ?? -1;
    log('[NotificationService] Navigating to chat, chatId: $chatId');

    final String otherUserName = message.data[NotificationConstants.otherUserNameKey] ?? '';
    final String otherUserAvatar = message.data[NotificationConstants.otherUserAvatarKey] ?? '';
    final String? otherUserIdStr = message.data[NotificationConstants.otherUserIdKey];
    final int? otherUserId = otherUserIdStr != null ? int.tryParse(otherUserIdStr) : null;

    log('[NotificationService] User data - name: $otherUserName, avatar: $otherUserAvatar, userId: $otherUserId');


    NavigationHelper.navigateToChat(
      chatId: chatId,
      otherUserName: otherUserName,
      otherUserAvatar: otherUserAvatar,
      otherUserId: otherUserId,
    );
  }

  void _navigateToLectureScreen(RemoteMessage message) {
    final String? sessionIdStr = message.data[NotificationConstants.sessionIdKey];
    if (sessionIdStr == null) {
      log('[NotificationService] ⚠️ No session_id in notification data');
      _navigateToNotificationsScreen();
      return;
    }

    final int sessionId = int.tryParse(sessionIdStr) ?? -1;
    log('[NotificationService] Navigating to lecture, sessionId: $sessionId');


    NavigationHelper.navigateToLecture(sessionId: sessionId);
  }

  void _navigateToReportScreen(RemoteMessage message) {
    final String? reportIdStr = message.data[NotificationConstants.reportIdKey];
    log('[NotificationService] Navigating to report, reportId: $reportIdStr');


    NavigationHelper.navigateToReport(reportId: int.tryParse(reportIdStr ?? '0') ?? 0);
  }

  void _navigateToNotificationsScreen() {
    log('[NotificationService] Navigating to notifications screen');
    NavigationHelper.navigateToNotifications();
  }

  Future<void> _saveFcmTokenToStorage(String? token) async {
    await GetStorage().write(StorageEnum.fcmToken.name, token);
  }

  Future<void> _createAndroidNotificationChannel() async {
    const mainChannel = AndroidNotificationChannel(
      NotificationConstants.highImportanceChannelId,
      NotificationConstants.highImportanceChannelName,
      description: NotificationConstants.highImportanceChannelDescription,
      importance: Importance.high,
    );

    const sessionsChannel = AndroidNotificationChannel(
      'sessions_channel',
      'Session Notifications',
      description: 'تنبيهات مواعيد السيشنز',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    final plugin = _localNotifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await plugin?.createNotificationChannel(mainChannel);
    await plugin?.createNotificationChannel(sessionsChannel);
  }

  Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(NotificationConstants.androidIcon);
    const darwinSettings = DarwinInitializationSettings();

    const initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationResponse,
    );
  }

  bool _shouldShowNotification(RemoteNotification? notification, AndroidNotification? android) {
    return notification != null && android != null;
  }

  Future<void> _displayLocalNotification(RemoteNotification notification, RemoteMessage message) async {
    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      _buildNotificationDetails(),
      payload: jsonEncode(message.data),
    );
  }

  NotificationDetails _buildNotificationDetails() {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationConstants.highImportanceChannelId,
        NotificationConstants.highImportanceChannelName,
        channelDescription: NotificationConstants.highImportanceChannelDescription,
        importance: Importance.max,
        priority: Priority.high,
        icon: NotificationConstants.androidIcon,
        playSound: true,
        enableVibration: true,
        channelShowBadge: true,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );
  }

  void _logNotificationData(RemoteMessage message) {
    log('[NotificationService] Notification data: ${message.data}');
    log('[NotificationService] Type: ${message.data[NotificationConstants.typeKey]}');
  }

  void _processChatNotification(RemoteMessage message) {
    if (_isChatNotification(message)) {
      log('[NotificationService] Processing chat notification');
      final chatId = message.data[NotificationConstants.chatIdKey];
      if (chatId != null && _chatsCubit != null) {
        _chatsCubit!.hasMore = true;
        _chatsCubit!.getMessages(chatId: chatId, isInitial: true, showLoader: false);
      }
    }
  }

  void _processReportNotification(RemoteMessage message) {
    if (_isReportNotification(message)) {
      log('[NotificationService] Processing report notification');
    }
  }

  void _processGeneralNotification(RemoteMessage message) {
    final notification = GetLatestNotificationDatumEntities(
      id: int.tryParse(message.data[NotificationConstants.notificationIdKey] ?? '0') ?? 0,
      title: message.notification?.title ?? '',
      message: message.notification?.body ?? '',
      read: false,
      type: message.data[NotificationConstants.typeKey] ?? 'info',
    );
    _notificationCubit?.addRealTimeNotification(notification);
  }

  bool _isChatNotification(RemoteMessage message) {
    return message.data[NotificationConstants.typeKey] == NotificationConstants.chatNotificationType;
  }

  bool _isReportNotification(RemoteMessage message) {
    return message.data[NotificationConstants.typeKey] == NotificationConstants.reportNotificationType;
  }

  bool _areNotificationsEnabled(NotificationSettings settings) {
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  void _onNotificationResponse(NotificationResponse details) {
    log('[NotificationService] 🔔 Notification tapped with payload: ${details.payload}');
    
    if (details.payload == null) {
      log('[NotificationService] ⚠️ No payload in notification response');
      return;
    }

    try {
      final Map<String, dynamic> data = jsonDecode(details.payload!);
      final String? type = data[NotificationConstants.typeKey];

      switch (type) {
        case NotificationConstants.chatNotificationType:
          final String chatId = data[NotificationConstants.chatIdKey] ?? '';
          if (chatId.isNotEmpty) {
            final String otherUserName = data[NotificationConstants.otherUserNameKey] ?? '';
            final String otherUserAvatar = data[NotificationConstants.otherUserAvatarKey] ?? '';
            final String? otherUserIdStr = data[NotificationConstants.otherUserIdKey];
            final int? otherUserId = otherUserIdStr != null ? int.tryParse(otherUserIdStr) : null;
            
            NavigationHelper.navigateToChat(
              chatId: int.tryParse(chatId) ?? 0,
              otherUserName: otherUserName,
              otherUserAvatar: otherUserAvatar,
              otherUserId: otherUserId,
            );
          }
          break;
        case NotificationConstants.sessionNotificationType:
        case NotificationConstants.lectureNotificationType:
          final String sessionId = data[NotificationConstants.sessionIdKey] ?? '';
          if (sessionId.isNotEmpty) {
            NavigationHelper.navigateToLecture(sessionId: int.tryParse(sessionId) ?? 0);
          }
          break;
        case NotificationConstants.reportNotificationType:
          final String reportId = data[NotificationConstants.reportIdKey] ?? '';
          if (reportId.isNotEmpty) {
            NavigationHelper.navigateToReport(reportId: int.tryParse(reportId) ?? 0);
          }
          break;
        default:
          NavigationHelper.navigateToNotifications();
      }
    } catch (e) {
      log('[NotificationService] ❌ Error processing notification payload: $e');
    }
  }

  Future<void> scheduleSessionNotification({
    required int sessionId,
    required DateTime sessionTime,
    required String sessionTitle,
    String? sessionDescription,
  }) async {
    final notificationTime = sessionTime.subtract(const Duration(minutes: 30));
    final now = DateTime.now();

    if (notificationTime.isBefore(now)) {
      log('[NotificationService] ⏭️ Notification time has passed, skipping');
      return;
    }

    if (!_isFlutterLocalNotificationsInitialized) {
      await setupFlutterNotifications();
    }

    try {
      final notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          'sessions_channel',
          'Session Notifications',
          channelDescription: 'تنبيهات مواعيد السيشنز',
          importance: Importance.max,
          priority: Priority.high,
          icon: NotificationConstants.androidIcon,
          playSound: true,
          enableVibration: true,
          channelShowBadge: true,
        ),
        iOS: const DarwinNotificationDetails(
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

      log('[NotificationService] ✅ Notification scheduled for: $notificationTime');
    } catch (e) {
      log('[NotificationService] ❌ Error scheduling notification: $e');
      rethrow;
    }
  }

  Future<void> cancelSessionNotification(int sessionId) async {
    try {
      await _localNotifications.cancel(sessionId);
    } catch (e) {
      log('[NotificationService] Error cancelling notification: $e');
    }
  }

  Future<void> cancelAllNotifications() async {
    try {
      await _localNotifications.cancelAll();
    } catch (e) {
      log('[NotificationService] Error cancelling all notifications: $e');
    }
  }

  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _localNotifications.pendingNotificationRequests();
  }

  void checkPendingNotifications() {
    log('[NotificationService] Checking pending notifications');
    
    if (_pendingMessage == null) {
      log('[NotificationService] No pending notifications');
      return;
    }

    if (navKey.currentState == null) {
      log('[NavigationHelper] navKey not ready, retrying in 300ms');
      Future.delayed(const Duration(milliseconds: 300), checkPendingNotifications);
      return;
    }

    final type = _pendingMessage!.data[NotificationConstants.typeKey];
    log('[NotificationService] Processing pending notification type: $type');

    _handleNotificationNavigation(_pendingMessage!);
    _pendingMessage = null;
  }
}

class NavigationHelper {
  static void navigateToChat({
    required int chatId,
    String? otherUserName,
    String? otherUserAvatar,
    int? otherUserId,
  }) {
    log('[NavigationHelper] Attempting to navigate to chat: $chatId, name: $otherUserName');
    _executeNavigation(
      operation: () {
        if (navKey.currentState == null) {
          log('[NavigationHelper] ❌ navKey.currentState is null');
          return false;
        }

        navKey.currentState?.pushNamedAndRemoveUntil(
          RoutePaths.layoutPath,
          (route) => false,
        );

        navKey.currentState?.pushNamed(
          RoutePaths.dmViewPath,
          arguments: {
            'chatId': chatId.toString(),
            'name': otherUserName ?? '',
            'image': otherUserAvatar ?? '',
          },
        );
        return true;
      },
      onRetry: () => navigateToChat(
        chatId: chatId,
        otherUserName: otherUserName,
        otherUserAvatar: otherUserAvatar,
        otherUserId: otherUserId,
      ),
    );
  }

  static void navigateToLecture({required int sessionId}) {
    log('[NavigationHelper] Attempting to navigate to lecture: $sessionId');
    _executeNavigation(
      operation: () {
        if (navKey.currentState == null) {
          log('[NavigationHelper] ❌ navKey.currentState is null');
          return false;
        }

        navKey.currentState?.pushNamedAndRemoveUntil(
          RoutePaths.layoutPath,
          (route) => false,
        );

        navKey.currentState?.pushNamed(
          RoutePaths.lectureView,
          arguments: sessionId,
        );
        return true;
      },
      onRetry: () => navigateToLecture(sessionId: sessionId),
    );
  }

  static void navigateToReport({required int reportId}) {
    log('[NavigationHelper] Attempting to navigate to report: $reportId');
    _executeNavigation(
      operation: () {
        if (navKey.currentState == null) {
          log('[NavigationHelper] ❌ navKey.currentState is null');
          return false;
        }

        navKey.currentState?.pushNamedAndRemoveUntil(
          RoutePaths.layoutPath,
          (route) => false,
        );

        navKey.currentState?.pushNamed(
          RoutePaths.lectureReportView,
          arguments: {
            'sessionId': reportId,
            'programId': 0,
            'userId': <int>[],
          },
        );
        return true;
      },
      onRetry: () => navigateToReport(reportId: reportId),
    );
  }

  static void navigateToNotifications() {
    log('[NavigationHelper] Attempting to navigate to notifications');
    _executeNavigation(
      operation: () {
        if (navKey.currentState == null) {
          log('[NavigationHelper] ❌ navKey.currentState is null');
          return false;
        }

        navKey.currentState?.pushNamedAndRemoveUntil(
          RoutePaths.layoutPath,
          (route) => false,
        );

        navKey.currentState?.pushNamed(RoutePaths.homeNotificationView);
        return true;
      },
      onRetry: navigateToNotifications,
    );
  }

  static void navigateToHome() {
    log('[NavigationHelper] Navigating to home/layout');
    if (navKey.currentState == null) {
      log('[NavigationHelper] ❌ Cannot navigate - navKey not ready');
      return;
    }

    navKey.currentState?.pushNamedAndRemoveUntil(
      RoutePaths.layoutPath,
      (route) => false,
    );
  }

  static void _executeNavigation({
    required bool Function() operation,
    required void Function() onRetry,
    int maxRetries = 3,
    int retryDelayMs = 500,
  }) async {
    for (int attempt = 1; attempt <= maxRetries; attempt++) {
      log('[NavigationHelper] Navigation attempt $attempt of $maxRetries');
      
      if (navKey.currentState == null) {
        log('[NavigationHelper] ⏳ navKey not ready, waiting...');
        await Future.delayed(Duration(milliseconds: retryDelayMs));
        continue;
      }

      try {
        final success = operation();
        if (success) {
          log('[NavigationHelper] ✅ Navigation successful');
          return;
        }
      } catch (e) {
        log('[NavigationHelper] ❌ Navigation error: $e');
      }

      if (attempt < maxRetries) {
        await Future.delayed(Duration(milliseconds: retryDelayMs));
      }
    }

    log('[NavigationHelper] ⚠️ Navigation failed after $maxRetries attempts');
    onRetry();
  }
}