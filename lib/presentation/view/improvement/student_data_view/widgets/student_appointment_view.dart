import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:flutter/material.dart';

class TimeTable extends StatelessWidget {
  const TimeTable({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => LectureTimeTableContainer(index: index),
      itemCount: 4,
      separatorBuilder: (context, index) => 16.ph,
    );
  }
}