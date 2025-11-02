// import 'dart:developer';
//
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:eazifly/data/models/home/show_user_profile_model/show_user_profile_model.dart';
// import 'package:flutter/material.dart' hide Badge;
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class StudentProfileImage extends StatelessWidget {
//   const StudentProfileImage({
//     super.key,
//     required this.user,
//   });
//
//   final UserModel? user;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       clipBehavior: Clip.antiAlias,
//       decoration: const BoxDecoration(
//         shape: BoxShape.circle,
//       ),
//       child: CachedNetworkImage(
//         height: 100.h,
//         width: 100.w,
//         fit: BoxFit.contain,
//         imageUrl: user?.image ?? "",
//         errorListener: (err) => log('Image load failed: $err'),
//         placeholder: (context, url) => Container(
//           color: Colors.grey[200], // Loading background
//           child:
//               const Center(child: CircularProgressIndicator()),
//         ),
//         errorWidget: (context, url, error) => Container(
//           color: Colors.grey[200], // Error background
//           child: Image.network(
//               "https://hossam.mallahsoft.com/storage/client/instructor/1742280038.png"),
//         ),
//       ),
//     );
//   }
// }
