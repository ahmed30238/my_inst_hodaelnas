// import 'dart:developer';


// class NotificationHelper {
//   NotificationHelper._();

//   static final NotificationHelper instance = NotificationHelper._();
//   late FirebaseMessaging messaging;
//   Future<void> initializeFirebase() async {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//     messaging = FirebaseMessaging.instance;

//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       announcement: false,
//       badge: true,
//       carPlay: false,
//       criticalAlert: false,
//       provisional: false,
//       sound: true,
//     );
//   }

//   Future<String?> getFcmToken() async {
//     String? token = '';
//     try {
//       token = await messaging.getToken();
//       prefs?.setString(AppEnum.fcmToken.name, token ?? "");
//     } catch (error) {
//       log(error.toString());
//     }
//     return token;
//   }
// }
