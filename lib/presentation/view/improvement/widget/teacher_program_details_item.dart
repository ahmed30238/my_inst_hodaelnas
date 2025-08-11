import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/presentation/view/improvement/widget/dumy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TeacherProgramDetailsItem extends StatelessWidget {
  final TeacherProgramDetailsModel model;
  final GetProgramsEntity? dataModel;
  final int index;
  final int listIndex;
  const TeacherProgramDetailsItem({
    super.key,
    required this.model,
    required this.dataModel,
    required this.index,
    required this.listIndex,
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
              ? ProgramStatusWidget(
                  state: "${dataModel?.data?[listIndex].status?.key}",
                  label: dataModel?.data?[listIndex].status?.label ?? "",
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      model.icon,
                      fit: BoxFit.scaleDown,
                      colorFilter: ColorFilter.mode(
                        MainColors.blueTextColor,
                        BlendMode.srcIn,
                      ),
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

class ProgramStatusWidget extends StatelessWidget {
  const ProgramStatusWidget({
    super.key,
    required this.state,
    required this.label,
  });
  final String state;
  final String label;
  @override
  Widget build(BuildContext context) {
    switch (state) {
      case "archived":
        return TextedContainer(
          width: 65.w,
          height: 26.h,
          radius: 55.r,
          text: label,
          containerColor: MainColors.lightYellow,
          textColor: MainColors.yellow,
          fontSize: 12,
        );
      case "published":
        return TextedContainer(
          width: 65.w,
          height: 26.h,
          radius: 55.r,
          text: label,
          containerColor: MainColors.lightblue,
          textColor: MainColors.blueTextColor,
          fontSize: 12,
        );
      // case "completed":
      //   return TextedContainer(
      //     width: 65.w,
      //     height: 26.h,
      //     radius: 55.r,
      //     text: "مكتمل",
      //     containerColor: MainColors.lightgreenColor,
      //     textColor: MainColors.greenTeal,
      //     fontSize: 12,
      //   );

      default:
        return TextedContainer(
          width: 65.w,
          height: 26.h,
          radius: 55.r,
          text: "مشكلة",
          containerColor: MainColors.lightgreenColor,
          textColor: MainColors.greenTeal,
          fontSize: 12,
        );
    }
  }
}
