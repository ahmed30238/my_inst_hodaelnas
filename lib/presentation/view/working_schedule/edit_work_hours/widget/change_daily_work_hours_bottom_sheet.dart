// import 'package:eazifly/core/extensions/num_extentions.dart';
// import 'package:eazifly/core/helper_methods/helper_methods.dart';
// import 'package:eazifly/core/theme/colors/main_colors.dart';
// import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
// import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
// import 'package:eazifly/presentation/view/working_schedule/widget/start_time_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class ChangeDailyWorkingScheduleBottomSheet extends StatelessWidget {
//   final String? time;
//   const ChangeDailyWorkingScheduleBottomSheet({
//     super.key,
//     required this.cubit,
//     this.time,
//   });

//   final WorkingScheduleCubit cubit;

//   @override
//   Widget build(BuildContext context) {
//     // generateTimeSlots();
//     return Container(
//       width: double.infinity,
//       height: 167.h,
//       decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r)),
//       child: Column(
//         children: [
//           24.ph,
//           Text(
//             "تغيير مواعيد العمل اليومية",
//             style: MainTextStyle.boldTextStyle(fontSize: 14),
//           ),
//           24.ph,
//           BlocBuilder(
//             bloc: cubit,
//             builder: (context, state) => SizedBox(
//               height: 43.h,
//               child: ListView.separated(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w),
//                 scrollDirection: Axis.horizontal,
//                 itemBuilder: (context, index) {
//                   bool isSelected = index == cubit.startTimeIndex;
//                   return StartTimeWidget(
                    
//                     color: isSelected ? MainColors.lightblue : null,
//                     startTime: generateTimeSlots24Hour()[index],
//                     onTap: () {
//                       cubit.changeStartTimeIndex(index);
//                       cubit.vvv(generateTimeSlots24Hour()[index]);
//                       print(cubit.vvv(generateTimeSlots24Hour()[index]));
//                     },
//                   );
//                 },
//                 separatorBuilder: (context, index) => 8.pw,
//                 itemCount: generateTimeSlots24Hour().length,
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
