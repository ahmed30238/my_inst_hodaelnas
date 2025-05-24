import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/enums/week_days_enum.dart';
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

  @override
  void initState() {
    WorkingScheduleCubit.get(context).getAvailability();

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
    refreshData();
    super.didPopNext();
  }

  void refreshData() {
    setState(() {});
    WorkingScheduleCubit.get(context).sendAvailabilityData();
    // WorkingScheduleCubit.get(context).dayAppointmentList;
    print('يتم تحديث البيانات الآن');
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
        builder: (context, state) => cubit.getAvailablityEntities == null
            ? ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
                itemBuilder: (context, index) {
                  return const ScheduleDayItemShimmer();
                },
                separatorBuilder: (context, index) =>
                    const SeparatedWidget(verticalPadding: 0),
                itemCount: 1
                // weekDaysList.length,
                )
            : ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
                itemBuilder: (context, index) {
                  var availabilityItem =
                      cubit.getAvailablityEntities?.data?.friday;
                  var availabilityList = cubit.getAvailablityEntities?.data;
                  return ScheduleDayItem(
                    noDates: availabilityList?.friday?.isEmpty,
                    availableDates: List.generate(
                      availabilityList?.friday?.length ?? 0,
                      (index) => ScheduleRow(
                        index: index,
                        isditable: false,
                        startTime:
                            availabilityItem?[index].startTime?.substring(0, 5),
                        endTime:
                            availabilityItem?[index].endTime?.substring(0, 5),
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
                itemCount: 1
                // cubit.getAvailablityEntities?.data?.length ?? 0
                ),
      ),
    );
  }
}
