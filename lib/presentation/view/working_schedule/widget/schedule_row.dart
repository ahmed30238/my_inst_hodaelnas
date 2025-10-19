import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/end_time_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/start_time_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ignore: must_be_immutable
class ScheduleRow extends StatelessWidget {
  final int? dayIndex;
  final int index;
  String? startTime;
  String? endTime;
  final VoidCallback? onStartTap;
  final VoidCallback? onEndTimeTap;
  final bool isEditable;
  final bool isValid;
  final bool overlapValidation;

  ScheduleRow({
    super.key,
    required this.index,
    this.startTime,
    this.endTime,
    this.onStartTap,
    this.onEndTimeTap,
    required this.isEditable,
    this.dayIndex,
    required this.isValid,
    required this.overlapValidation,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = WorkingScheduleCubit.get(context);
    final lang = context.loc!;
    cubit.updateOverLap(overlapValidation);

    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              StartTimeWidget(
                hasOverlap: overlapValidation,
                startTime: startTime ?? "",
                onTap: onStartTap,
              ),
              12.pw,
              EndTimeWidget(
                hasOverlap: overlapValidation,
                isValid: isValid,
                onTap: onEndTimeTap,
                endTime: "$endTime",
              ),
              10.pw,
              isEditable
                  ? Padding(
                      padding: EdgeInsets.only(top: 0.h),
                      child: InkWell(
                        onTap: () {
                          if (cubit
                              .dayAppointmentList[dayIndex ?? 0]
                              .isNotEmpty) {
                            cubit.removeItem(dayIndex ?? 0, index);
                          } else {
                            cubit.changeFreeDayState();
                          }
                        },
                        child: Icon(Icons.close, size: 18.r),
                      ),
                    )
                  : 0.ph,
            ],
          ),
          if (!isValid) ...{
            4.ph,
            Text(
              lang.endTimeAfterStart,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 11,
                color: MainColors.onError,
              ),
            ),
          },
          if (overlapValidation) ...{
            4.ph,
            Text(
              lang.timeOverlap,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 11,
                color: MainColors.onError,
              ),
            ),
          },
        ],
      ),
    );
  }
}
