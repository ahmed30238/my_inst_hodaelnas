import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureReportDetailsView extends StatelessWidget {
  const LectureReportDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onLeadinTap: () => back(context),
        mainTitle: "تقرير 1",
        leadingText: "بيانات الطالب",
        leadingCustomWidth: 120.w,
        isCenterTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                24.ph,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      Text(
                        "بيانات الطالب",
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 12,
                          color: MainColors.grayTextColors,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28.w),
                        child: Text(
                          "إسم البرنامج",
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 12,
                            color: MainColors.grayTextColors,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                14.ph,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      Row(
                        children: [
                          AvatarImage(
                            width: 24.w,
                            height: 24.h,
                          ),
                          8.pw,
                          Text(
                            "أحمد أيمن",
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 12,
                              // color: MainColors.grayTextColors,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          "واجب الرياضيات للصف السادس الإبتدائي",
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 12,
                            // color: MainColors.grayTextColors,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                40.ph,
                Container(
                  padding: EdgeInsets.all(16.r),
                  height: 123.h,
                  // constraints: BoxConstraints(
                  //   // minHeight: 123.h,
                  // ),
                  width: double.infinity,
                  color: MainColors.veryLightGrayFormField,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "تقرير 1",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 15,
                          color: MainColors.blueTextColor,
                        ),
                      ),
                      8.ph,
                      Expanded(
                        child: Text(
                          "مثال :هذا النص هو جزء من عملية تحسين تجربة المستخدم من خلال النص. مثال :هذا النص هو جزء من عملية تحسين تجربة المستخدم من خلال النص.",
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 12,
                            color: MainColors.grayTextColors,
                          ).copyWith(
                            height: 1.5.h,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          const StudentsChangeItem(
            alignment: MainAxisAlignment.spaceEvenly,
            allStudentLength: 5,
            currentStudent: 4,
            studentName: "الاسم",
          ),
        ],
      ),
    );
  }
}
