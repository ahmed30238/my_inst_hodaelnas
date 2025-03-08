import 'package:eazifly/core/component/custom_container_button.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class UpperLectureTimeTablePartItem extends StatelessWidget {
  final int index;

  const UpperLectureTimeTablePartItem({
    required this.index,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: index == 0 ? 8.h : 12.h,
            right: 4.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                child: Text(
                  "محاضرة رياضيات للصف السادس",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                  ),
                ),
              ),
              4.ph,
              index == 0
                  ? Text(
                      "إسم البرنامج",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 12,
                        color: MainColors.grayTextColors,
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
        CustomContainerButton(index: index),
      ],
    );
  }
}