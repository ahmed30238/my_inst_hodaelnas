import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/lecture_container_downside.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/lecture_container_upperside.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LectureDetailsContainer extends StatelessWidget {
  const LectureDetailsContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      height: 108.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: MainColors.veryLightGrayFormField,
        border: Border.all(
          color: MainColors.formFieldGrayBorderColor,
        ),
      ),
      child: Column(
        children: [
          const LectureDetailsContainerUpperSide(),
          const CustomHorizontalDivider(),
          10.ph,
          const LectureDetailsContainerDownSide(),
        ],
      ),
    );
  }
}



List<double> audioData = List.generate(100, (index) => (index % 5).toDouble());


class IconTextModel {
  final String icon;
  final String text;

  IconTextModel({required this.icon, required this.text});
}

var iconTextList = [
  IconTextModel(
    icon: MyImages.calender,
    text: "منذ 12 دقيقة",
  ),
  IconTextModel(
    icon: MyImages.clock,
    text: "12:30 م",
  ),
  IconTextModel(
    icon: MyImages.drawerSett,
    text: "30 دقيقة",
  ),
];

class Item extends StatelessWidget {
  const Item({
    super.key,
    required this.icon,
    required this.text,
    this.centerItemPadding,
  });

  final String icon;
  final String text;
  final double? centerItemPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: centerItemPadding ?? 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            height: 16.h,
            width: 16.w,
            colorFilter: const ColorFilter.mode(
              MainColors.blueTextColor,
              BlendMode.srcIn,
            ),
          ),
          4.pw,
          Text(
            text,
            style: MainTextStyle.boldTextStyle(
              fontSize: 12,
            ),
          )
        ],
      ),
    );
  }
}

class CustomHorizontalDivider extends StatelessWidget {
  const CustomHorizontalDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Divider(
      color: MainColors.lightGray,
      thickness: 1.5,
    );
  }
}
