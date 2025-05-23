import 'dart:convert';
import 'dart:developer';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/domain/entities/destroy_availability_time_entities.dart';
import 'package:eazifly/domain/entities/get_availability_entities.dart';
import 'package:eazifly/domain/entities/instructor_availability_time_entities.dart';
import 'package:eazifly/domain/use_cases/destroy_availability_time_usecase.dart';
import 'package:eazifly/domain/use_cases/get_avalability_usecase.dart';
import 'package:eazifly/domain/use_cases/instructor_availability_usecase.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quick_log/quick_log.dart';

class WorkingScheduleCubit extends Cubit<WorkingScheduleState> {
  WorkingScheduleCubit({
    required this.destroyAvailabilityTimeUsecase,
    required this.instructorAvailabilityUsecase,
    required this.getAvalabilityUsecase,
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
    log("$dayIndex");
    ScheduleRow scheduleRow = ScheduleRow(
      overlapValidation: false,
      isValid: true,
      index: index,
      dayIndex: dayIndex,
      startTime: selectedTime(generateTimeSlots24Hour()[startTimeIndex + 2]),
      endTime: selectedTime(generateTimeSlots24Hour()[startTimeIndex + 4]),
      isditable: isEditable,
    );
    if (dayIndex >= 0 && dayIndex < 7) {
      dayAppointmentList[dayIndex].add(scheduleRow);
      emit(AddToList());
    }

    return dayAppointmentList;
  }

  Logger logger = const Logger("schedule Logger");
  //! ########################## API ###############################
  List<DayAvailabilityToJson> availability = [];
  List<TimeSlotToJson> timeSlots = [];
  fillTimeSlots() {
    timeSlots.add(
      TimeSlotToJson(
        startTime: "startTime",
        endTime: "endTime",
      ),
    );
  }

  void fillAvailability() {
    availability.clear();
    List<String> weekDays = [
      "Saturday",
      "Sunday",
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
    ];

    for (int i = 0; i < dayAppointmentList.length; i++) {
      if (dayAppointmentList[i].isNotEmpty) {
        List<TimeSlotToJson> slots = dayAppointmentList[i].map((row) {
          return TimeSlotToJson(
            startTime: row.startTime ?? "00:00",
            endTime: row.endTime ?? "00:00",
          );
        }).toList();

        availability.add(
          DayAvailabilityToJson(
            day: weekDays[i],
            timeSlots: slots,
          ),
        );
      }
    }
  }

  InstructorAvailabilityEntities? instructorAvailabilityEntities;
  InstructorAvailabilityUsecase instructorAvailabilityUsecase;
  void instructorAvailabilty() {
    var loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );

    emit(InstructorAvailabilityLoadingState());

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

  void sendAvailabilityData() {
    // fillAvailability();
    instructorAvailabilty();
    getAvailability();
  }

  GetAvailabilityEntities? getAvailablityEntities;
  GetAvalabilityUsecase getAvalabilityUsecase;
  void getAvailability() async {
    emit(GetAvalabilityLoadingState());

    final res = await getAvalabilityUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        emit(GetAvalabilityErrorState(l.message));
      },
      (r) {
        getAvailablityEntities = r;
        emit(GetAvalabilitySuccessState());
      },
    );
  }
  //! ########################## API ###############################

  void editStartTime(BuildContext context, int dayIndex, int index) {
    var times = generateTimeSlots24Hour();
    dayAppointmentList[dayIndex][index].startTime =
        selectedTime(times[startTimeIndex]);
    emit(EditStartTime());
  }

  void editEndTime(BuildContext context, int dayIndex, int index) {
    var times = generateTimeSlots24Hour();
    dayAppointmentList[dayIndex][index].endTime =
        selectedTime(times[startTimeIndex]);
    emit(EditEndTime());
  }

  void removeItem(int dayIndex, int index) {
    dayAppointmentList[dayIndex].removeAt(index);
    print(index);
    emit(RemoveFromList());
  }

  String selectedTime(String time) {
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

  @override
  Future<void> close() {
    return super.close();
  }
}
