import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/horizntal_divider.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WorkingSchedule extends StatelessWidget {
  const WorkingSchedule({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "ساعات العمل الأسبوعية",
        leadingText: "الإعدادات",
        isCenterTitle: true,
        customAction: [
          InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              RoutePaths.editWorkHours,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AppbarIconWidget(
                iconWidget: SvgPicture.asset(
                  MyImages.edit,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
          ),
        ],
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        itemBuilder: (context, index) => ScheduleDayItem(
          noDates: index == 3 || index == 6 ? true : false,
          dayText: weekDaysList[index],
        ),
        separatorBuilder: (context, index) => const Column(
          children: [
            // 10.ph,
            CustomHorizontalDivider(),
          ],
        ),
        itemCount: weekDaysList.length,
      ),
    );
  }
}

List<String> weekDaysList = [
  "السبت",
  "الاحد",
  "الاثنين",
  "الثلاثاء",
  "الاربعاء",
  "الخميس",
  "الجمعة",
];

class ScheduleDayItem extends StatelessWidget {
  final String dayText;
  final bool? noDates;
  const ScheduleDayItem({
    super.key,
    required this.dayText,
    this.noDates = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 50.w,
            child: Text(
              dayText,
              style: MainTextStyle.boldTextStyle(
                fontSize: 15,
                color: MainColors.blackText,
              ),
            ),
          ),
          8.pw,
          noDates!
              ? Text(
                  "لا يوجد مواعيد",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.blueTextColor,
                  ),
                )
              : Column(
                  children: List.generate(
                    WorkingScheduleCubit.get(context).scheduleRowList.length,
                    (index) => WorkingScheduleCubit.get(context)
                        .scheduleRowList[index],
                  ).itemPadding(
                    bottomPadding: 8.h,
                    isLasItem: false,
                    lastItemBottomPadding: 0.h,
                  ),
                ),
        ],
      ),
    );
  }
}
