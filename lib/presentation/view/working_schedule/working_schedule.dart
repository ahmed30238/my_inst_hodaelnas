import 'dart:convert';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_day_item.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_storage/get_storage.dart';

class WorkingSchedule extends StatefulWidget {
  const WorkingSchedule({super.key});

  @override
  State<WorkingSchedule> createState() => _WorkingScheduleState();
}

class _WorkingScheduleState extends State<WorkingSchedule> with RouteAware {
  late final RouteObserver<PageRoute> routeObserver;
  late final LoginDataModel loginData;

  @override
  void initState() {
    super.initState();
    loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );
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
    WorkingScheduleCubit.get(context).instructorAvailabilty();
    // WorkingScheduleCubit.get(context).dayAppointmentList;
    print('يتم تحديث البيانات الآن');
  }

  @override
  Widget build(BuildContext context) {
    // var cubit = WorkingScheduleCubit.get(context);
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
      body: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          itemBuilder: (context, index) {
            var ddd = loginData.availabilityTime?[index];
            return ScheduleDayItem(
              noDates: loginData.availabilityTime?.isEmpty,
              availableDates: List.generate(
                  loginData.availabilityTime?.length ?? 0,
                  (index) => ScheduleRow(
                      index: index,
                      isditable: false,
                      startTime: ddd?.startTime?.substring(0,5) ?? "",
                      endTime: ddd?.endTime?.substring(0,5) ?? "",
                      dayIndex: index,
                      isValid: true,
                      overlapValidation: false)),
              dayText: ddd?.day?.substring(0, 3) ?? "",
              dayIndex: index,
            );
          },
          separatorBuilder: (context, index) =>
              const SeparatedWidget(verticalPadding: 0),
          itemCount: 
          loginData.availabilityTime?.length ?? 0
          // weekDaysList.length,
          ),
    );
  }
}
