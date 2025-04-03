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
    Widget scheduleRow = ScheduleRow(
      dayIndex: dayIndex,
      startTime: "00 : 00",
      endTime: "00 : 00",
      onStartTap: () => showModalSheet(
        context,
        widget: ChangeDailyWorkingScheduleBottomSheet(
          cubit: this,
        ),
      ),
      isditable: isEditable,
    );
    // weekDaysList يجب أن يكون لديك قائمة بالأيام مثل
    // scheduleRowList يجب أن يكون لديك قائمة بالـ Widgets تمثل المواعيد

    // التأكد من أن الفهرس ضمن النطاق الصحيح (0-6)
    if (dayIndex >= 0 && dayIndex < 7) {
      dayAppointmentList[dayIndex].add(Padding(
        padding: EdgeInsets.only(bottom: 8.0.h),
        child: scheduleRow,
      ));
      emit(AddToList());
    }

    return dayAppointmentList;
  }

  void editStartTime(BuildContext context, int dayIndex) {
    dayAppointmentList[dayIndex].add(
      Padding(
        padding: EdgeInsets.only(bottom: 8.0.h),
        child: ScheduleRow(
          dayIndex: dayIndex,
          startTime: vvv("55"),
          endTime: "00 : 00",
          isditable: true,
        ),
      ),
    );
    emit(AddToList());
  }

  void removeLastItem(int dayIndex) {
    dayAppointmentList[dayIndex].removeLast();
    emit(RemoveFromList());
  }

  String vvv(String time) {
    String selectedTime = time;
    emit(AddToList());
    return selectedTime;
  }

  int startTimeIndex = 0;
  void changeStartTimeIndex(int index) {
    startTimeIndex = index;
    emit(ChangeStartTimeIndex());
  }
}
