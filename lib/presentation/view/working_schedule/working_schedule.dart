import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/dummy_data.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_day_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WorkingSchedule extends StatelessWidget {
  const WorkingSchedule({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit  = WorkingScheduleCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "ساعات العمل الأسبوعية",
        leadingText: "الإعدادات",
        isCenterTitle: true,
        customAction: [
          InkWell(
            onTap: () => Navigator.pushReplacementNamed(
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

          noDates: cubit.dayAppointmentList[index].isEmpty,
          dayText: weekDaysList[index],
          dayIndex: index,
        ),
        separatorBuilder: (context, index) => const SeparatedWidget(verticalPadding: 0),
        itemCount: weekDaysList.length,
      ),
    );
  }
}