import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/end_time_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/start_time_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ignore: must_be_immutable
class ScheduleRow extends StatelessWidget {
  final int? dayIndex;
  String? startTime;
  String? endTime;
  final VoidCallback? onStartTap;
  final VoidCallback? onEndTimeTap;
  final bool isditable;

  ScheduleRow({
    super.key,
    this.startTime,
    this.endTime,
    this.onStartTap,
    this.onEndTimeTap,
    required this.isditable,
    this.dayIndex,
  });
  @override
  Widget build(BuildContext context) {
    // var cubit = WorkingScheduleCubit.get(context);
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          StartTimeWidget(
            startTime: startTime ?? "",
            onTap: onStartTap,
          ),
          12.pw,
          EndTimeWidget(
            onTap: onEndTimeTap,
            endTime: endTime ?? "",
          ),
          10.pw,
        ],
      ),
    );
  }
}
