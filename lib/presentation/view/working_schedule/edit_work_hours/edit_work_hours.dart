import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/animated_edition_item.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditWorkHours extends StatelessWidget {
  const EditWorkHours({super.key});

  @override
  Widget build(BuildContext context) {
    WorkingScheduleCubit cubit = WorkingScheduleCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "تعديل ساعات العمل",
        leadingText: "الإعدادات",
        onLeadinTap: () =>
            Navigator.pushReplacementNamed(context, RoutePaths.workingSchedule),
        isCenterTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          16.ph,
          Text(
            "ساعات العمل الأسبوعية",
            style: MainTextStyle.boldTextStyle(fontSize: 15),
          ),
          8.ph,
          Text(
            "أختر ساعات العمل المناسبة",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
              color: MainColors.grayTextColors,
            ),
          ),
          24.ph,
          BlocBuilder<WorkingScheduleCubit, WorkingScheduleState>(
            builder: (context, state) {
              return Align(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => AnimatedEditionItem(
                    day: weekDaysList[index],
                    freeDay: cubit.dayAppointmentList[index].isEmpty,
                    dayIndex: index,
                    // index: index,
                  ),
                  separatorBuilder: (context, index) => 5.ph,
                  itemCount: weekDaysList.length,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
