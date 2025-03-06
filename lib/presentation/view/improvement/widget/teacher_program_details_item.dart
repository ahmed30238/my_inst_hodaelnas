import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/improvement/widget/dumy_data.dart';
import 'package:eazifly/presentation/view/notification/widgets/notification_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TeacherProgramDetailsItem extends StatelessWidget {
  final TeacherProgramDetailsModel model;
  final int index;
  const TeacherProgramDetailsItem({
    super.key,
    required this.model,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            model.title,
            style: MainTextStyle.mediumTextStyle(
              color: MainColors.grayTextColors,
              fontSize: 12,
            ),
          ),
          4.ph,
          index == 2
              ? TextedContainer(
                  width: 65.w,
                  height: 26.h,
                  radius: 55.r,
                  text: "مكتمل",
                  containerColor: MainColors.lightgreenColor,
                  textColor: MainColors.greenTeal,
                  fontSize: 12,
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      model.icon,
                      fit: BoxFit.scaleDown,
                      color: MainColors.blueTextColor,
                      
                    ),
                    4.pw,
                    Text(
                      model.subTitle,
                      style: MainTextStyle.boldTextStyle(
                        color: MainColors.blackText,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
