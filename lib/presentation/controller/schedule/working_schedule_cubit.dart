import 'package:eazifly/domain/entities/destroy_availability_time_entities.dart';
import 'package:eazifly/domain/use_cases/destroy_availability_time_usecase.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/animated_edition_item.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkingScheduleCubit extends Cubit<WorkingScheduleState> {
  WorkingScheduleCubit({
    required this.destroyAvailabilityTimeUsecase,
  }) : super(WorkingScheduleInitial());

  static WorkingScheduleCubit get(context) => BlocProvider.of(context);
  bool isFreeDay = false;

  changeFreeDayState() {
    isFreeDay = !isFreeDay;
    emit(ChangeFreeDayState());
  }

  List<List<ScheduleRow>> dayAppointmentList = List.generate(7, (_) => []);

  List<List<Widget>> fillDayList(
    int dayIndex,
    int index,
    BuildContext context, {
    VoidCallback? onStartTimeTap,
    VoidCallback? onEndTimeTap,
    bool isEditable = true,
  }) {
    ScheduleRow scheduleRow = ScheduleRow(
      index: index,
      dayIndex: dayIndex,
      startTime: "00 : 00",
      endTime: "00 : 00",
      isditable: isEditable,
    );
    if (dayIndex >= 0 && dayIndex < 7) {
      dayAppointmentList[dayIndex].add(scheduleRow);
      emit(AddToList());
    }

    return dayAppointmentList;
  }

  void editStartTime(BuildContext context, int dayIndex, int index) {
    dayAppointmentList[dayIndex][index].startTime =
        vvv(workingHoursList[startTimeIndex]);
    emit(EditStartTime());
  }

  void editEndTime(BuildContext context, int dayIndex, int index) {
    dayAppointmentList[dayIndex][index].endTime =
        vvv(workingHoursList[startTimeIndex]);
    emit(EditEndTime());
  }

  void removeLastItem(int dayIndex, int index) {
    dayAppointmentList[dayIndex].removeAt(index);
    print(index);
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

  DestroyAvailabilityTimeEntities? destroyAvailabilityTimeEntities;
  DestroyAvailabilityTimeUsecase destroyAvailabilityTimeUsecase;
  void destroyAvailabilityTime() {
    destroyAvailabilityTimeUsecase
        .call(
      parameter: DestroyAvailabilityTimeParameters(
        timeSlotId: 2,
        // timeSlotId: dayAppointmentList[dayIndex][index].timeSlotId,
      ),
    )
        .then((value) {
      value.fold(
        (failure) {
          emit(DestroyAvailabilityTimeErrorState(failure.message));
        },
        (data) {
          destroyAvailabilityTimeEntities = data;
          emit(DestroyAvailabilityTimeSuccessState());
        },
      );
    });
  }
}
