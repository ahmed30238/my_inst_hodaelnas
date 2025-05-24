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
              (index) {
                String text;
                if (staticData) {
                  switch (index) {
                    case 0:
                      text = titles.name;
                      break;
                    case 1:
                      text = titles.age;
                      break;
                    case 2:
                      text = titles.renewalDate;
                      break;
                    case 3:
                    default:
                      text = titles.attendancePrecent;
                      break;
                  }
                } else {
                  switch (index) {
                    case 0:
                      text = "${user?.firstName ?? ''} ${user?.lastName ?? ''}";
                      break;
                    case 1:
                      text = user?.age ?? '';
                      break;
                    case 2:
                      text = userProfileModel?.renewDate != null
                          ? userProfileModel!.renewDate!
                              .toIso8601String()
                              .substring(0, 9)
                          : '';
                      break;
                    case 3:
                    default:
                      text = "78 %";
                      break;
                  }
                }

                return SizedBox(
                  width: 76.75.w,
                  child: Center(
                    child: Text(
                      text,
                      overflow: TextOverflow.visible,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: style?.copyWith(
                            color: index == 3 ? MainColors.blueTextColor : null,
                          ) ??
                          MainTextStyle.mediumTextStyle(
                            fontSize: 12,
                            color: MainColors.grayTextColors,
                          ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
