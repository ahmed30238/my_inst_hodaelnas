import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:flutter/material.dart';

class TimeTable extends StatelessWidget {
  const TimeTable({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => Column(
        children: [
          LectureTimeTableContainer(index: index),
          index == 3 ? 16.ph : 0.ph,
        ],
      ),
      itemCount: 6,
      separatorBuilder: (context, index) => 16.ph,
    );
  }
}
