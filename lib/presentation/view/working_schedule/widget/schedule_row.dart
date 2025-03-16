import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/end_time_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/start_time_widget.dart';
import 'package:flutter/material.dart';

class ScheduleRow extends StatelessWidget {
  const ScheduleRow({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const StartTimeWidget(),
        12.pw,
        const EndTimeWidget(),
      ],
    );
  }
}