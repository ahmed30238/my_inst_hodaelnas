import 'dart:convert';

import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/domain/entities/destroy_availability_time_entities.dart';
import 'package:eazifly/domain/entities/instructor_availability_time_entities.dart';
import 'package:eazifly/domain/use_cases/destroy_availability_time_usecase.dart';
import 'package:eazifly/domain/use_cases/instructor_availability_usecase.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class WorkingScheduleCubit extends Cubit<WorkingScheduleState> {
  WorkingScheduleCubit({
    required this.destroyAvailabilityTimeUsecase,
    required this.instructorAvailabilityUsecase,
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
      overlapValidation: false,
      isValid: true,
      index: index,
      dayIndex: dayIndex,
      startTime: vvv(generateTimeSlots24Hour()[startTimeIndex + 2]),
      endTime: vvv(generateTimeSlots24Hour()[startTimeIndex + 4]),
      isditable: isEditable,
    );
    if (dayIndex >= 0 && dayIndex < 7) {
      dayAppointmentList[dayIndex].add(scheduleRow);
      emit(AddToList());
    }

    return dayAppointmentList;
  }

  void editStartTime(BuildContext context, int dayIndex, int index) {
    var times = generateTimeSlots24Hour();
    dayAppointmentList[dayIndex][index].startTime = vvv(times[startTimeIndex]);
    emit(EditStartTime());
  }

  void editEndTime(BuildContext context, int dayIndex, int index) {
    var times = generateTimeSlots24Hour();

    dayAppointmentList[dayIndex][index].endTime = vvv(times[startTimeIndex]);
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

  //! ########################## API ###############################

  InstructorAvailabilityEntities? instructorAvailabilityEntities;
  InstructorAvailabilityUsecase instructorAvailabilityUsecase;
  void instructorAvailabilty() {
    var loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );
    emit(InstructorAvailabilityLoadingState());
    List<TimeSlotToJson> timeSlots = [
      TimeSlotToJson(
        startTime: "09:00",
        endTime: "12:00",
      ),
    ];
    List<DayAvailabilityToJson> availability = [
      DayAvailabilityToJson(day: "Monday", timeSlots: timeSlots),
    ];
    instructorAvailabilityUsecase
        .call(
      parameter: InstructorAvailabilityParameters(
        data: PostAvailabilityTimeDataToJson(
          availability: availability,
          instructorId: loginData.id ?? 0,
        ),
      ),
    )
        .then((value) {
      value.fold(
        (failure) {
          emit(InstructorAvailabilityErrorState(failure.message));
        },
        (data) {
          instructorAvailabilityEntities = data;
          emit(InstructorAvailabilitySuccessState());
        },
      );
    });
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
