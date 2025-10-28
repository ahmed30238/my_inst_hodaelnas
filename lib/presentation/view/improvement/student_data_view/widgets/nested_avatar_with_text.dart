import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NestedAvatarWithText extends StatelessWidget {
  final List<String?>? studentImage;
  final List<String?>? studentName;
  final int studentCount;

  const NestedAvatarWithText({
    super.key,
    required this.studentImage,
    required this.studentName,
    required this.studentCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          height: 44.h,
          width: 34.w * (studentCount > 5 ? 5 : studentCount),
          child: Stack(
            alignment: Alignment.centerRight,
            children: List.generate(
              studentCount > 5 ? 5 : studentCount,
              (index) => Positioned(
                right: 30.w * index.toDouble(),
                child: AvatarImage(
                  height: 44.h,
                  borderColor: MainColors.background,
                  borderWidth: 1.w,
                  imageUrl: studentImage?[index],
                  width: 44.w,
                  name: studentName?[index],
                  radius: 12.r,
                ),
              ),
            ),
          ),
        ),
        5.pw,
        Text(
          "$studentCount+",
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.secondaryDark,
          ),
        ),
      ],
    );
  }
}
