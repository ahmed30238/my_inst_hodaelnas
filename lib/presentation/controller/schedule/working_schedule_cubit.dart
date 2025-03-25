import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/animated_edition_item.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/change_daily_work_hours_bottom_sheet.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkingScheduleCubit extends Cubit<WorkingScheduleState> {
  WorkingScheduleCubit() : super(WorkingScheduleInitial());

  static WorkingScheduleCubit get(context) => BlocProvider.of(context);
  bool isFreeDay = false;

  changeFreeDayState() {
    isFreeDay = !isFreeDay;
    emit(ChangeFreeDayState());
  }

  // قائمة رئيسية تحتوي على مواعيد كل يوم في الأسبوع
  List<List<Widget>> dayAppointmentList = List.generate(7, (_) => []);

// دالة لملء القائمة بالمواعيد لكل يوم
  List<List<Widget>> fillDayList(
    int dayIndex,
    BuildContext context, {
    VoidCallback? onStartTimeTap,
    VoidCallback? onEndTimeTap,
    bool isEditable = false,
  }) {
    // weekDaysList يجب أن يكون لديك قائمة بالأيام مثل
    // scheduleRowList يجب أن يكون لديك قائمة بالـ Widgets تمثل المواعيد

    // التأكد من أن الفهرس ضمن النطاق الصحيح (0-6)
    if (dayIndex >= 0 && dayIndex < 7) {
      dayAppointmentList[dayIndex].add(Padding(
        padding: EdgeInsets.only(bottom: 8.h),
        child: ScheduleRow(
          dayIndex: dayIndex,
          startTime: vvv(workingHoursList.isNotEmpty
              ? workingHoursList[startTimeIndex]
              : "00 : 00"),
          onTap: () => showModalSheet(
            context,
            isFixedSize: true,
            minHeight: 167.h,
            maxHeight: 167.h,
            isDismissed: true,
            safeArea: true,
            widget: ChangeDailyWorkingScheduleBottomSheet(cubit: this),
          ),
          isditable: isEditable,
        ),
      ));
      emit(AddToList());
    }

    return dayAppointmentList;
  }

  // List<Widget> scheduleRowList = [
  //   ScheduleRow(
  //     onTap: () {},
  //     isditable: true,
  //   ),
  // ];
  // addToScheduleList(BuildContext context, int index) {
  //   scheduleRowList.insert(
  //     index,
  //     ScheduleRow(
  //       isditable: true,
  //       startTime: vvv(workingHoursList.isNotEmpty
  //           ? workingHoursList[startTimeIndex]
  //           : "00 : 00"),
  //       onTap: () => showModalSheet(
  //         context,
  //         isFixedSize: true,
  //         minHeight: 167.h,
  //         maxHeight: 167.h,
  //         isDismissed: true,
  //         safeArea: true,
  //         widget: ChangeDailyWorkingScheduleBottomSheet(cubit: this),
  //       ),
  //     ),
  //   );
  //   emit(AddToList());
  // }

  void removeLastItem(int dayIndex) {
    dayAppointmentList[dayIndex].removeLast();
    emit(RemoveFromList());
  }

  String vvv(String time) {
    String selectedTime = time;
    return selectedTime;
  }

  int startTimeIndex = 0;
  changeStartTimeIndex(int index) {
    startTimeIndex = index;
    emit(ChangeStartTimeIndex());
  }
}
