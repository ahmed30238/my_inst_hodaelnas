import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/end_time_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/start_time_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleRow extends StatelessWidget {
  final int? dayIndex;
  final String? startTime;
  final VoidCallback onTap;
  final bool isditable;

  const ScheduleRow({
    super.key,
    this.startTime,
    required this.onTap,
    required this.isditable,
    this.dayIndex,
  });
  @override
  Widget build(BuildContext context) {
    var cubit = WorkingScheduleCubit.get(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        StartTimeWidget(
          startTime: startTime ?? "",
          onTap: onTap,
        ),
        12.pw,
        EndTimeWidget(
          onTap: () {},
          startTime: startTime ?? "",
        ),
        10.pw,
        isditable
            ? InkWell(
                //! close icon
                onTap: () {
                  if (cubit.dayAppointmentList[dayIndex ?? 0].isNotEmpty) {
                    cubit.removeLastItem(dayIndex ?? 0);
                  } else {
                    cubit.changeFreeDayState();
                  }
                },
                child: Icon(
                  Icons.close,
                  size: 18.r,
                ),
              )
            : 0.ph,
      ],
    );
  }
}
