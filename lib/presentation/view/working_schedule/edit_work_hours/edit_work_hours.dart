import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/enums/week_days_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/animated_edition_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditWorkHours extends StatelessWidget {
  const EditWorkHours({super.key});

  @override
  Widget build(BuildContext context) {
    WorkingScheduleCubit cubit = WorkingScheduleCubit.get(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kTextTabBarHeight.h),
        child: BlocBuilder<WorkingScheduleCubit, WorkingScheduleState>(
          builder: (context, state) {
            return CustomAppBar(
              mainTitle: "تعديل ساعات العمل",
              leadingText: "الإعدادات",
              onLeadinTap: () {
                if (cubit.dayAppointmentList.isEmpty) {
                  Navigator.pop(context,);
                } else if (cubit.isOverlap) {
                  delightfulToast(
                      message: "لا يمكن تعديل المواعيد بسبب وجود تداخل",
                      context: context);
                } else {
                  Navigator.pop(context, 'تم_الحفظ');
                }
              },
              isCenterTitle: true,
            );
          },
        ),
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
              color: MainColors.onSurfaceSecondary,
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
                    index: index,
                    day: WeekDaysEnum.values[index].title,
                    freeDay: cubit.dayAppointmentList[index].isEmpty,
                    dayIndex: index,
                  ),
                  separatorBuilder: (context, index) => 5.ph,
                  itemCount: WeekDaysEnum.values.length,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
