import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/home/show_user_profile_model/show_user_profile_model.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowTexts extends StatelessWidget {
  final UserProfileDataModel? userProfileModel;
  final TextStyle? style;
  final bool staticData;
  final bool? attendancePercent;
  const RowTexts({
    super.key,
    this.userProfileModel,
    this.staticData = false,
    this.style,
    this.attendancePercent = false,
  });

  @override
  Widget build(BuildContext context) {
    var user = userProfileModel?.user;
    return SizedBox(
      height: 33.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ...List.generate(
              4,
              (index) => SizedBox(
                width: 76.75.w,
                child: Center(
                  child: Text(
                    overflow: TextOverflow.ellipsis,
                    staticData
                        ? index == 0
                            ? titles.name
                            : index == 1
                                ? titles.age
                                : index == 2
                                    ? titles.renewalDate
                                    : titles.attendancePrecent
                        : index == 0
                            ? "${user?.firstName} ${user?.lastName}"
                            : index == 1
                                ? "${user?.age}"
                                : index == 2
                                    ? "${userProfileModel?.renewDate?.toUtc().year}-${userProfileModel?.renewDate?.toUtc().month}-${userProfileModel?.renewDate?.toUtc().day}"
                                    : "78 %",
                    style: style?.copyWith(
                          color: index == 3 ? MainColors.blueTextColor : null,
                        ) ??
                        MainTextStyle.mediumTextStyle(
                          fontSize: 12,
                          color: MainColors.grayTextColors,
                        ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
