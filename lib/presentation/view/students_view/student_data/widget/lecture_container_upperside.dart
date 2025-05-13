// import 'package:eazifly/core/component/custom_elevated_btn.dart';
// import 'package:eazifly/core/component/voice_message_widget.dart';
// import 'package:eazifly/core/extensions/num_extentions.dart';
// import 'package:eazifly/core/images/my_images.dart';
// import 'package:eazifly/core/theme/colors/main_colors.dart';
// import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
// import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class LectureDetailsContainerUpperSide extends StatelessWidget {
//   final bool? isNextLect;
//   final ShowUserProfileEntities model;

//   const LectureDetailsContainerUpperSide(
//       {super.key, this.isNextLect = false, required this.model});

//   @override
//   Widget build(BuildContext context) {
//     var program = model.data?.program;
//     var diffTime = program?.nextSession?.compareTo(DateTime.now());
//     var diffHour = program?.nextSession?.difference(DateTime.now());
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 8.w),
//       child: SizedBox(
//         height: 50.h,
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           // mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             SvgPicture.asset(
//               height: 24.h,
//               width: 24.w,
//               fit: BoxFit.scaleDown,
//               MyImages.sandGlass,
//             ),
//             8.pw,
//             SizedBox(
//               width: !isNextLect! ? 72.w : 140.w,
//               child: Text(
//                 !isNextLect! ? "إسم المحاضرة" : " إسم المحاضرة القادمة",
//                 style: MainTextStyle.boldTextStyle(
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//             19.pw,
//             !isNextLect!
//                 ? VoiceMessageWidget(
//                     justWave: true,
//                     areaWidth: 85.w,
//                     width: 60.w,
//                     activeSliderColor: MainColors.red,
//                     noises: 16,
//                   )
//                 : const SizedBox(),
//             const Spacer(),
//             !isNextLect!
//                 ? Padding(
//                     padding: EdgeInsets.symmetric(vertical: 8.h),
//                     child: CustomMaterialButton(
//                       text: "أعادة دخول",
//                       onPressed: () {},
//                       width: 89.w,
//                       height: 32.h,
//                       color: MainColors.lightRed,
//                       radius: 32.r,
//                       textSize: 12,
//                       textColor: MainColors.red,
//                     ),
//                   )
//                 : Container(
//                     width: 120.w,
//                     height: 32.h,
//                     decoration: BoxDecoration(
//                         color: MainColors.lightblue,
//                         borderRadius: BorderRadius.circular(20.r)),
//                     child: Center(
//                       child: Text.rich(
//                         TextSpan(children: [
//                           TextSpan(
//                             text: "${diffHour.toString().substring(0, 4)} ساعة",
//                             style: MainTextStyle.boldTextStyle(
//                               fontSize: 12,
//                               color: MainColors.blueTextColor,
//                             ),
//                           ),
//                           TextSpan(
//                             text: "  :  ",
//                             style: MainTextStyle.boldTextStyle(
//                               fontSize: 12,
//                             ),
//                           ),
//                           TextSpan(
//                             text: "$diffTime يوم",
//                             style: MainTextStyle.boldTextStyle(
//                               fontSize: 12,
//                               color: MainColors.blueTextColor,
//                             ),
//                           ),
//                         ]),
//                       ),
//                     ),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }
// }
