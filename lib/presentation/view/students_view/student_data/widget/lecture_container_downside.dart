import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/times_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureDetailsContainerDownSide extends StatelessWidget {
  final bool? isNextLect;
  const LectureDetailsContainerDownSide({
    super.key,
    this.isNextLect = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          iconTextList.length,
          (index) => TimesItem(
            centerItemPadding: 16.w,
            icon: iconTextList[index].icon,
            text: index == 0
                ? !isNextLect!
                    ? iconTextList[index].text
                    : "10-12-2024"
                : iconTextList[index].text,
          ),
        ),
      ),
    );
  }
}
