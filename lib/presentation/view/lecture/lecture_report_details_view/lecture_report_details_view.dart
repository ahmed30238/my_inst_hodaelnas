import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/context.dart';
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
    final lang = context.loc!;

    return Scaffold(
      appBar: CustomAppBar(
        onLeadinTap: () => back(context),
        mainTitle: lang.report1,
        leadingText: lang.studentData,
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
                        lang.studentData,
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 12,
                          color: MainColors.onSurfaceSecondary,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28.w),
                        child: Text(
                          lang.programName,
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 12,
                            color: MainColors.onSurfaceSecondary,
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
                            lang.ahmadAymen,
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
                          lang.mathHomeworkGradeSixPrimary,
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
                  color: MainColors.inputFill,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lang.report1,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 15,
                          color: MainColors.primary,
                        ),
                      ),
                      8.ph,
                      Expanded(
                        child: Text(
                          lang.reportExample,
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 12,
                            color: MainColors.onSurfaceSecondary,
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
          StudentsChangeItem(
            alignment: MainAxisAlignment.spaceEvenly,
            allStudentLength: 5,
            currentStudent: 4,
            studentName: lang.userName,
          ),
        ],
      ),
    );
  }
}