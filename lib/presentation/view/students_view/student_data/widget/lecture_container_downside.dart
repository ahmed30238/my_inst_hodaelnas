import 'package:eazifly/presentation/view/students_view/student_data/widget/lecture_details_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureDetailsContainerDownSide extends StatelessWidget {
  const LectureDetailsContainerDownSide({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // height: 44.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          3,
          (index) => Item(
            centerItemPadding: 16.w,
            icon: iconTextList[index].icon,
            text: iconTextList[index].text,
          ),
        ),
      ),
    );
  }
}
