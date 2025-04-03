// import 'package:eazifly/core/extensions/num_extentions.dart';
// import 'package:eazifly/core/theme/colors/main_colors.dart';
// import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
// import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
// import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/adding_icon_container.dart';
// import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/animated_edition_item.dart';
// import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
// import 'package:flutter/material.dart';

// class FreeDayWiget extends StatelessWidget {
//   const FreeDayWiget({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     var cubit = WorkingScheduleCubit.get(context);
//     return Row(
//       children: [
//         Text(
//           "السبت",
//           style: MainTextStyle.boldTextStyle(
//             fontSize: 15,
//             color: MainColors.blackText,
//           ),
//         ),
//         10.pw,
//         Text(
//           "لا يوجد مواعيد",
//           style: MainTextStyle.boldTextStyle(
//             fontSize: 16,
//             color: MainColors.blueTextColor,
//           ),
//         ),
//         20.pw,
//         AddingIconContainer(
//           onTap: () {
//             if (cubit.dayAppointmentList.isEmpty) {
//               cubit.dayAppointmentList.add(
//                 [
//                   ScheduleRow(
//                     startTime:
//                         cubit.vvv(workingHoursList[cubit.startTimeIndex]),
//                     isditable: true,
//                     onStartTap: () {},
//                     onEndTimeTap: () {},
//                   )
//                 ],
//               );
//             }
//             cubit.changeFreeDayState();
//           },
//         ),
//       ],
//     );
//   }
// }
