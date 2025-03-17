import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/animated_edition_item.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/change_daily_work_hours_bottom_sheet.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkingScheduleCubit extends Cubit<WorkingScheduleState> {
  WorkingScheduleCubit() : super(WorkingScheduleInitial()) {}

  static WorkingScheduleCubit get(context) => BlocProvider.of(context);
  bool isFreeDay = false;

  changeFreeDayState() {
    isFreeDay = !isFreeDay;
    emit(ChangeFreeDayState());
  }

  List<Widget> scheduleRowList = [];
  addToScheduleList(BuildContext context) {
    scheduleRowList.add(
      ScheduleRow(
        isditable: true,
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
      ),
    );
    emit(AddToList());
  }

  void removeLastItem() {
    scheduleRowList.removeLast();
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
