import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/enums/week_days_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_day_item.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_day_item_shimmer.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WorkingSchedule extends StatefulWidget {
  const WorkingSchedule({super.key});

  @override
  State<WorkingSchedule> createState() => _WorkingScheduleState();
}

class _WorkingScheduleState extends State<WorkingSchedule> with RouteAware {
  late final RouteObserver<PageRoute> routeObserver;
  late WorkingScheduleCubit cubit;

  @override
  void initState() {
    cubit = context.read<WorkingScheduleCubit>();
    cubit.getAvailability();
    super.initState();
    routeObserver = RouteObserver<PageRoute>();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    if (cubit.dayAppointmentList.isNotEmpty) {
      refreshData();
    } else {
      log("Empty");
    }
    super.didPopNext();
  }

  void refreshData() {

    // تحقق أولًا أن الليستة غير فاضية
    if (cubit.dayAppointmentList.every((day) => day.isEmpty)) {
      log("لن يتم إرسال أي بيانات لأن الليستة فارغة");
      delightfulToast(message: "لم يتم تعديل أي مواعيد", context: context);
      return;
    }

    // إذا الليستة تحتوي بيانات، أرسلها
    cubit.sendAvailabilityData();
    Future.delayed(
      const Duration(milliseconds: 500),
      () async {
        print("getting new data");
        await cubit.getAvailability();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var cubit = WorkingScheduleCubit.get(context);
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
            ).then(
              (value) {
                if (value == 'تم_الحفظ') {
                  // نفّذ اللوجيك هنا عند العودة
                  refreshData();
                  print('تم العودة مع تحديث البيانات');
                } else {
                  log("empty");
                }
              },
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
      body: BlocBuilder(
        bloc: cubit,
        builder: (context, state) => cubit.getAvailabilityLoading
            ? ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
                itemBuilder: (context, index) {
                  return const ScheduleDayItemShimmer();
                },
                separatorBuilder: (context, index) => 10.ph,
                itemCount: 7)
            : ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
                itemBuilder: (context, index) {
                  final availabilityData = cubit.getAvailablityEntities?.data;

                  final daysMap = {
                    "Saturday": availabilityData?.saturday,
                    "Sunday": availabilityData?.sunday,
                    "Monday": availabilityData?.monday,
                    "Tuesday": availabilityData?.tuesday,
                    "Wednesday": availabilityData?.wednesday,
                    "Thursday": availabilityData?.thursday,
                    "Friday": availabilityData?.friday,
                  };

                  final daysList = daysMap.entries.toList();
                  final slots = daysList[index].value ?? [];

                  return ScheduleDayItem(
                    noDates: slots.isEmpty,
                    availableDates: List.generate(
                      slots.length,
                      (i) => ScheduleRow(
                        index: i,
                        isditable: false,
                        startTime: slots[i].startTime?.substring(0, 5),
                        endTime: slots[i].endTime?.substring(0, 5),
                        dayIndex: index,
                        isValid: true,
                        overlapValidation: false,
                      ),
                    ),
                    dayText: WeekDaysEnum.values[index].title,
                    dayIndex: index,
                  );
                },
                separatorBuilder: (context, index) =>
                    const SeparatedWidget(verticalPadding: 0),
                itemCount: WeekDaysEnum.values.length,
                // cubit.getAvailablityEntities?.data?.length ?? 0
              ),
      ),
    );
  }
}
