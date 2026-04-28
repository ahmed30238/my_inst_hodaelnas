// import 'dart:convert';
// import 'dart:developer';
// import 'dart:io' show Platform;
// import 'package:eazifly/core/enums/chat_types.dart';
// import 'package:eazifly/core/enums/storage_enum.dart';
// import 'package:eazifly/core/routes/paths.dart';
// import 'package:eazifly/core/routes/router.dart';
// import 'package:eazifly/domain/entities/get_latest_notifications_entities.dart';
// import 'package:eazifly/firebase_options.dart';
// import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
// import 'package:eazifly/presentation/controller/home_notification/home_notification_cubit.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:timezone/data/latest.dart' as tz_data;
// import 'package:timezone/timezone.dart' as tz;
// import 'package:permission_handler/permission_handler.dart';

// // ✅ 1. أضف الـ notification types الجديدة في NotificationConstants
// class NotificationConstants {
//   static const String highImportanceChannelId = 'high_importance_channel';
//   static const String highImportanceChannelName =
//       'High Importance Notifications';
//   static const String highImportanceChannelDescription =
//       'This channel is used for important notifications.';
//   static const String androidIcon = '@mipmap/ic_launcher';

//   static const String chatNotificationType = 'chat';
//   static const String reportNotificationType = 'report';
//   static const String sessionNotificationType = 'session'; // ← جديد
//   static const String lectureNotificationType = 'lecture'; // ← جديد

//   static const String chatIdKey = 'chat_id';
//   static const String typeKey = 'type';
//   static const String sessionIdKey = 'session_id'; // ← جديد
//   static const String reportIdKey = 'report_id'; // ← جديد
// }

// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   if (Firebase.apps.isEmpty) {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//   }
//   await NotificationService.instance.setupFlutterNotifications();
//   await NotificationService.instance.showNotification(message);
// }

// Future<bool> requestExactAlarmPermission() async {
//   if (Platform.isAndroid) {
//     // Android 12 (API 31) وأعلى
//     final status = await Permission.scheduleExactAlarm.status;

//     if (status.isDenied) {
//       log('⚠️ Exact alarm permission denied, requesting...');
//       final result = await Permission.scheduleExactAlarm.request();

//       if (result.isGranted) {
//         log('✅ Exact alarm permission granted');
//         return true;
//       } else if (result.isPermanentlyDenied) {
//         log('❌ Exact alarm permission permanently denied');
//         // وجه اليوزر للإعدادات
//         await openAppSettings();
//         return false;
//       } else {
//         log('❌ Exact alarm permission denied');
//         return false;
//       }
//     } else if (status.isGranted) {
//       log('✅ Exact alarm permission already granted');
//       return true;
//     }
//   }

//   return true;
// }

// class NotificationService {
//   NotificationService._();

//   static final NotificationService instance = NotificationService._();

//   final FlutterLocalNotificationsPlugin _localNotifications =
//       FlutterLocalNotificationsPlugin();
//   bool _isFlutterLocalNotificationsInitialized = false;
//   late FirebaseMessaging _messaging;

//   HomeNotificationCubit? _notificationCubit;

//   void setCubit(HomeNotificationCubit cubit) {
//     _notificationCubit = cubit;
//   }

//   ChatsCubit? _chatsCubit;

//   Future<void> initializeFirebase() async {
//     if (Firebase.apps.isEmpty) {
//       await Firebase.initializeApp(
//         options: DefaultFirebaseOptions.currentPlatform,
//       );
//     }
//     _messaging = FirebaseMessaging.instance;
//   }

//   Future<String?> getFcmToken() async {
//     String? token = '';
//     try {
//       token = await _messaging.getToken();
//       await _saveFcmTokenToStorage(token);
//     } catch (error) {
//       log(error.toString());
//     }
//     return token;
//   }

//   Future<void> initialize() async {
//     // Initialize timezone data
//     tz_data.initializeTimeZones();
//     tz.setLocalLocation(tz.getLocation('Africa/Cairo'));

//     await initializeFirebase();

//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

//     final permissionSettings = await _requestNotificationPermission();

//     if (_areNotificationsEnabled(permissionSettings)) {
//       await requestExactAlarmPermission();
//       await _setupMessageHandlers();
//       await getFcmToken();
//     } else {
//       log('Notification permissions not granted - skipping setup');
//     }
//   }

//   /// Request notification permissions from user
//   Future<NotificationSettings> _requestNotificationPermission() async {
//     final settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//       provisional: false,
//       announcement: false,
//       carPlay: false,
//       criticalAlert: false,
//     );

//     log('Notification permission status: ${settings.authorizationStatus}');

//     switch (settings.authorizationStatus) {
//       case AuthorizationStatus.authorized:
//         log('User granted notification permissions');
//         break;
//       case AuthorizationStatus.denied:
//         log('User denied notification permissions');
//         break;
//       case AuthorizationStatus.notDetermined:
//         log('User has not determined notification permissions');
//         break;
//       case AuthorizationStatus.provisional:
//         log('User granted provisional notification permissions');
//         break;
//     }

//     return settings;
//   }

//   /// Setup Flutter local notifications
//   Future<void> setupFlutterNotifications() async {
//     if (_isFlutterLocalNotificationsInitialized) {
//       return;
//     }

//     await _createAndroidNotificationChannel();
//     await _initializeLocalNotifications();
//     _isFlutterLocalNotificationsInitialized = true;
//   }

//   /// Display notification to user
//   Future<void> showNotification(RemoteMessage message) async {
//     final notification = message.notification;
//     final android = message.notification?.android;

//     if (_shouldShowNotification(notification, android)) {
//       await _displayLocalNotification(notification!, message);
//     }
//   }

//   /// Setup message handlers for different app states
//   Future<void> _setupMessageHandlers() async {
//     FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
//     FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);
//     await _handleInitialMessage();
//   }

//   void _handleForegroundMessage(RemoteMessage message) {
//     _logNotificationData(message);
//     showNotification(message);
//     _processChatNotification(message);
//     _processGeneralNotification(message);
//   }

//   // صلح _handleBackgroundMessage عشان يشمل كل الأنواع
//   // ✅ 2. صلح _handleBackgroundMessage
//   void _handleBackgroundMessage(RemoteMessage message) {
//     _logNotificationData(message);
//     final type = message.data[NotificationConstants.typeKey];

//     switch (type) {
//       case NotificationConstants.chatNotificationType:
//         _navigateToChatScreen(message);
//         break;
//       case NotificationConstants.sessionNotificationType:
//       case NotificationConstants.lectureNotificationType:
//         _navigateToSessionScreen(message);
//         break;
//       case NotificationConstants.reportNotificationType:
//         _navigateToReportScreen(message);
//         break;
//       default:
//         _navigateToNotificationsScreen();
//     }
//   }

//   // ✅ 3. أضف navigation methods الجديدة
//   void _navigateToSessionScreen(RemoteMessage message) {
//     final String? sessionIdStr =
//         message.data[NotificationConstants.sessionIdKey];
//     final int sessionId = int.tryParse(sessionIdStr ?? '') ?? -1;
//     log("Navigating to session screen, sessionId: $sessionId");

//     if (navKey.currentState == null) {
//       log("Navigation key not ready, storing notification");
//       _pendingNotification = message;
//       return;
//     }

//     navKey.currentState?.pushNamed(
//       RoutePaths.lectureView,
//       arguments: sessionId,
//     );
//   }

//   _navigateToReportScreen(RemoteMessage message) {
//     final String reportIdStr = message.data[NotificationConstants.reportIdKey];
//     final int reportId = int.tryParse(reportIdStr) ?? -1;
//     log("Navigating to report screen, reportId: $reportId");
//     if (navKey.currentState == null) {
//       log("Navigation key not ready, storing notification");
//       _pendingNotification = message;
//       return;
//     }
//     navKey.currentState?.pushNamed(RoutePaths.lectureReportDetailsView);
//   }

//   void _navigateToNotificationsScreen() {
//     if (navKey.currentState == null) return;
//     navKey.currentState?.pushNamed(RoutePaths.homeNotificationView);
//   }

//   Future<void> _saveFcmTokenToStorage(String? token) async {
//     await GetStorage().write(StorageEnum.fcmToken.name, token);
//   }

//   Future<void> _createAndroidNotificationChannel() async {
//     // الـ channel الأصلي للـ Firebase
//     const mainChannel = AndroidNotificationChannel(
//       NotificationConstants.highImportanceChannelId,
//       NotificationConstants.highImportanceChannelName,
//       description: NotificationConstants.highImportanceChannelDescription,
//       importance: Importance.high,
//     );

//     // channel جديد للـ sessions
//     const sessionsChannel = AndroidNotificationChannel(
//       'sessions_channel',
//       'Session Notifications',
//       description: 'تنبيهات مواعيد السيشنز',
//       importance: Importance.max,
//       playSound: true,
//       enableVibration: true,
//     );

//     final plugin = _localNotifications
//         .resolvePlatformSpecificImplementation<
//           AndroidFlutterLocalNotificationsPlugin
//         >();

//     await plugin?.createNotificationChannel(mainChannel);
//     await plugin?.createNotificationChannel(sessionsChannel);
//   }

//   Future<void> _initializeLocalNotifications() async {
//     const initializationSettingsAndroid = AndroidInitializationSettings(
//       NotificationConstants.androidIcon,
//     );

//     final initializationSettingsDarwin = DarwinInitializationSettings();

//     final initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsDarwin,
//     );

//     await _localNotifications.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: _onNotificationTapped,
//     );
//   }

//   bool _shouldShowNotification(
//     RemoteNotification? notification,
//     AndroidNotification? android,
//   ) {
//     return notification != null && android != null;
//   }

//   Future<void> _displayLocalNotification(
//     RemoteNotification notification,
//     RemoteMessage message,
//   ) async {
//     await _localNotifications.show(
//       notification.hashCode,
//       notification.title,
//       notification.body,
//       _buildNotificationDetails(),
//       payload: jsonEncode(message.data),
//     );
//   }

//   NotificationDetails _buildNotificationDetails() {
//     return NotificationDetails(
//       // امسح const من هنا
//       android: AndroidNotificationDetails(
//         NotificationConstants.highImportanceChannelId,
//         NotificationConstants.highImportanceChannelName,
//         channelDescription:
//             NotificationConstants.highImportanceChannelDescription,
//         importance: Importance.max,
//         // غير من high لـ max
//         priority: Priority.high,
//         icon: NotificationConstants.androidIcon,
//         playSound: true,
//         // ضيف صوت
//         enableVibration: true,
//         // ضيف اهتزاز
//         channelShowBadge: true,
//       ),
//       iOS: DarwinNotificationDetails(
//         presentAlert: true,
//         presentBadge: true,
//         presentSound: true,
//       ),
//     );
//   }

//   void _logNotificationData(RemoteMessage message) {
//     log("this is notification${message.data.toString()}");
//     log("this is data ${message.data}");
//     log("${message.data[NotificationConstants.typeKey]}");
//     log("${message.data[NotificationConstants.chatIdKey]}");
//     log("${message.data[NotificationConstants.chatIdKey] is String}");
//   }

//   void _processChatNotification(RemoteMessage message) {
//     if (_isChatNotification(message)) {
//       log("Get message From Notif Service");
//       final chatId = message.data[NotificationConstants.chatIdKey];
//       log("id in notif ${message.data[NotificationConstants.chatIdKey]}");
//       _chatsCubit?.hasMore = true;
//       _chatsCubit?.getMessages(
//         chatId: chatId,
//         isInitial: true,
//         showLoader: false,
//       );
//     }
//   }

//   void _processReportNotification(RemoteMessage message) {
//     if (_isReportNotification(message)) {
//       log("Get message From Notif Service");
//       final reportId = message.data[NotificationConstants.reportIdKey];
//       log("id in notif ${message.data[NotificationConstants.reportIdKey]}");
//       // هنا ممكن تعمل fetch للتقرير الجديد لو حابب، أو تخزن الـ reportId في الـ cubit عشان تستخدمه لما تفتح الشاشة}
//     }
//   }

//   void _processGeneralNotification(RemoteMessage message) {
//     final notification = GetLatestNotificationDatumEntities(
//       id: int.tryParse(message.data["notification_id"] ?? 0),
//       title: message.notification?.title ?? '',
//       message: message.notification?.body ?? '',
//       read: false,
//       type: message.data['type'] ?? 'info',
//     );

//     _notificationCubit?.addRealTimeNotification(notification);
//   }

//   bool _isChatNotification(RemoteMessage message) {
//     return message.data[NotificationConstants.typeKey] ==
//         NotificationConstants.chatNotificationType;
//   }

//   bool _isReportNotification(RemoteMessage message) {
//     return message.data[NotificationConstants.typeKey] ==
//         NotificationConstants.reportNotificationType;
//   }

//   bool _areNotificationsEnabled(NotificationSettings settings) {
//     return settings.authorizationStatus == AuthorizationStatus.authorized ||
//         settings.authorizationStatus == AuthorizationStatus.provisional;
//   }

//   RemoteMessage? _pendingNotification;

//   void setChatsCubit(ChatsCubit cubit) {
//     _chatsCubit = cubit;
//   }

//   Future<void> _handleInitialMessage() async {
//     final initialMessage = await _messaging.getInitialMessage();
//     if (initialMessage != null) {
//       log("Got initial message from terminated state: ${initialMessage.data}");
//       // خزن فقط، متعالجش هنا - الـ app لسه بيتبني
//       _pendingNotification = initialMessage;
//     }
//   }

//   void _navigateToChatScreen(RemoteMessage message) async {
//     final String chatId = message.data[NotificationConstants.chatIdKey];
//     log("from firebase service chat id is => $chatId");

//     if (navKey.currentState == null) {
//       log("Navigation key not ready yet, storing notification");
//       _pendingNotification = message;
//       return;
//     }

//     log("navigating to chat screen");
//     await _chatsCubit?.getOldChats(specificChatType: ChatTypes.private);
//     _chatsCubit?.fillCurrentStudent(int.tryParse(chatId) ?? 0);
//     navKey.currentState?.pushNamed(
//       RoutePaths.dmViewPath,
//       arguments: {
//         "chatId": chatId,
//         "name": "${_chatsCubit?.currentStudent?.name}",
//         "image": _chatsCubit?.currentStudent?.image,
//       },
//     );
//   }

//   void checkPendingNotifications() {
//     if (_pendingNotification == null) {
//       log("No pending notifications to process");
//       return;
//     }

//     if (navKey.currentState == null) {
//       log("navKey not ready, retrying in 300ms");
//       Future.delayed(
//         const Duration(milliseconds: 300),
//         checkPendingNotifications,
//       );
//       return;
//     }

//     final type = _pendingNotification!.data[NotificationConstants.typeKey];
//     if (type == NotificationConstants.chatNotificationType &&
//         _chatsCubit == null) {
//       log("ChatsCubit not ready, retrying in 300ms");
//       Future.delayed(
//         const Duration(milliseconds: 300),
//         checkPendingNotifications,
//       );
//       return;
//     }

//     final message = _pendingNotification!;
//     _pendingNotification = null; // امسح قبل المعالجة عشان تمنع infinite loop
//     log("Processing pending notification: ${message.data}");
//     _handleBackgroundMessage(message);
//   }

//   // الموجود دلوقتي بيتعامل مع chat بس، محتاج تضيف session
//   void _onNotificationTapped(NotificationResponse details) {
//     log("Notification tapped with payload: ${details.payload}");
//     if (details.payload != null) {
//       try {
//         final Map<String, dynamic> data = jsonDecode(details.payload!);
//         final String? type = data[NotificationConstants.typeKey];

//         if (type == NotificationConstants.chatNotificationType) {
//           // الكود الموجود - تمام
//           final String chatId = data[NotificationConstants.chatIdKey];
//           if (navKey.currentState != null && _chatsCubit != null) {
//             _chatsCubit!.fillCurrentStudent(int.tryParse(chatId) ?? 0);
//             navKey.currentState!.pushNamed(
//               RoutePaths.dmViewPath,
//               arguments: {
//                 "chatId": chatId,
//                 "name": "${_chatsCubit?.currentStudent?.name}",
//                 "image": _chatsCubit?.currentStudent?.image,
//               },
//             );
//           } else {
//             _pendingNotification = RemoteMessage(data: data);
//             checkPendingNotifications();
//           }
//         } else if (type == NotificationConstants.sessionNotificationType ||
//             type == NotificationConstants.lectureNotificationType) {
//           // ← ضيف الـ case ده
//           _pendingNotification = RemoteMessage(data: data);
//           checkPendingNotifications();
//         } else {
//           // ← وده للـ general
//           _navigateToNotificationsScreen();
//         }
//       } catch (e) {
//         log("Error processing notification payload: $e");
//       }
//     }
//   }

//   /// Schedule a notification for a session 30 minutes before it starts
//   Future<void> scheduleSessionNotification({
//     required int sessionId,
//     required DateTime sessionTime,
//     required String sessionTitle,
//     String? sessionDescription,
//   }) async {
//     final notificationTime = sessionTime.subtract(Duration(minutes: 53));
//     final now = DateTime.now();

//     log('🔔 Attempting to schedule notification:');
//     log('   Session: $sessionTitle');
//     log('   Session time: $sessionTime');
//     log('   Notification time: $notificationTime');
//     log('   Current time: $now');

//     if (notificationTime.isBefore(now)) {
//       log('⏭️ Notification time has passed, skipping');
//       return;
//     }

//     if (!_isFlutterLocalNotificationsInitialized) {
//       await setupFlutterNotifications();
//     }

//     try {
//       // استخدم notification details خاصة للـ scheduled notifications
//       final notificationDetails = NotificationDetails(
//         android: AndroidNotificationDetails(
//           'sessions_channel', // استخدم channel ID مختلف للسيشنز
//           'Session Notifications',
//           channelDescription: 'تنبيهات مواعيد السيشنز',
//           importance: Importance.max,
//           priority: Priority.high,
//           icon: NotificationConstants.androidIcon,
//           playSound: true,
//           enableVibration: true,
//           channelShowBadge: true,
//         ),
//         iOS: DarwinNotificationDetails(
//           presentAlert: true,
//           presentBadge: true,
//           presentSound: true,
//         ),
//       );

//       await _localNotifications.zonedSchedule(
//         sessionId,
//         '🎓 عندك سيشن قريب!',
//         'سيشن "$sessionTitle" هيبدأ بعد نص ساعة',
//         tz.TZDateTime.from(notificationTime, tz.local),
//         notificationDetails,

//         androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//       );

//       log('✅ Notification scheduled successfully for: $notificationTime');
//     } catch (e) {
//       log('❌ Error scheduling notification: $e');
//       rethrow;
//     }
//   }

//   Future<void> scheduleMultipleSessionNotifications(
//     List<Map<String, dynamic>> sessions,
//   ) async {
//     for (var session in sessions) {
//       await scheduleSessionNotification(
//         sessionId: session['id'] as int,
//         sessionTime: session['start_time'] as DateTime,
//         sessionTitle: session['title'] as String,
//         sessionDescription: session['description'] as String?,
//       );
//     }
//   }

//   Future<void> cancelSessionNotification(int sessionId) async {
//     try {
//       await _localNotifications.cancel(sessionId);
//       log('Cancelled notification for session ID: $sessionId');
//     } catch (e) {
//       log('Error cancelling session notification: $e');
//     }
//   }

//   Future<void> cancelAllSessionNotifications() async {
//     try {
//       await _localNotifications.cancelAll();
//       log('Cancelled all scheduled notifications');
//     } catch (e) {
//       log('Error cancelling all notifications: $e');
//     }
//   }

//   Future<List<PendingNotificationRequest>> getPendingNotifications() async {
//     return await _localNotifications.pendingNotificationRequests();
//   }
// }
