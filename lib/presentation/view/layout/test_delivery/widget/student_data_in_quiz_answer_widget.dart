import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentDataInQuizAnswerWidget extends StatelessWidget {
  final String stdName;
  final String quizTitle;
  final String stdImage;

  const StudentDataInQuizAnswerWidget({
    super.key,
    required this.stdName,
    required this.quizTitle,
    required this.stdImage,
  });
  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80.w,
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                child: Text(
                  lang.studentData,
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
              8.ph,
              SizedBox(
                width: 108.57.w,
                child: Row(
                  children: [
                    AvatarImage(
                      shape: BoxShape.circle,
                      imageUrl: stdImage,
                      height: 24.h,
                      width: 24.w,
                    ),
                    8.pw,
                    Expanded(
                      child: Text(
                        stdName,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.pw,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80.w,
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                child: Text(
                 lang.examTitle,
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
              8.ph,
              SizedBox(
                child: Text(
                  quizTitle,
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
              ),
            ],
          )
        ],
      ).center(),
    );
  }
}
