// import 'package:flutter/material.dart';
// import 'package:shorebird_code_push/shorebird_code_push.dart';
// import 'dart:io';
//
// class UpdateService {
//   static final UpdateService _instance = UpdateService._internal();
//   late final ShorebirdUpdater _shorebirdCodePush;
//
//   factory UpdateService() {
//     return _instance;
//   }
//
//   UpdateService._internal() {
//     _shorebirdCodePush = ShorebirdUpdater();
//   }
//
//   Future<void> checkForUpdates(BuildContext context) async {
//     try {
//       final isAvailable = await _shorebirdCodePush.checkForUpdate();
//
//       if (isAvailable && context.mounted) {
//         _showUpdateDialog(context);
//       }
//     } catch (e) {
//       debugPrint('خطأ في فحص التحديثات: $e');
//     }
//   }
//
//   void _showUpdateDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         title: const Text('تحديث متاح'),
//         content: const Text(
//             'يوجد تحديث جديد للتطبيق. يرجى إعادة تشغيل التطبيق للحصول على آخر التحسينات.'
//         ),
//         actions: [
//           TextButton(
//             onPressed: () async {
//               await _downloadAndApplyUpdate(context);
//             },
//             child: const Text('تحديث الآن'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Future<void> _downloadAndApplyUpdate(BuildContext context) async {
//     if (context.mounted) {
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) => const AlertDialog(
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               CircularProgressIndicator(),
//               SizedBox(height: 16),
//               Text('جاري تحميل التحديث...'),
//             ],
//           ),
//         ),
//       );
//     }
//
//     try {
//       await _shorebirdCodePush.downloadUpdateIfAvailable();
//       exit(0);
//     } catch (e) {
//       debugPrint('خطأ في تحميل التحديث: $e');
//
//       if (context.mounted) {
//         Navigator.pop(context);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('حدث خطأ في تحميل التحديث. حاول مرة أخرى.'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }
// }