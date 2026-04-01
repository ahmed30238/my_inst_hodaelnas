import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/enums/week_days_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:eazifly/domain/entities/destroy_availability_time_entities.dart';
import 'package:eazifly/domain/entities/get_availability_entities.dart';
import 'package:eazifly/domain/entities/instructor_availability_time_entities.dart';
import 'package:eazifly/domain/use_cases/destroy_availability_time_usecase.dart';
import 'package:eazifly/domain/use_cases/get_avalability_usecase.dart';
import 'package:eazifly/domain/use_cases/instructor_availability_usecase.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkingScheduleCubit extends Cubit<WorkingScheduleState> {
  WorkingScheduleCubit({
    required this.destroyAvailabilityTimeUsecase,
    required this.instructorAvailabilityUsecase,
    required this.getAvalabilityUsecase,
  }) : super(WorkingScheduleInitial());

  static WorkingScheduleCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final InstructorAvailabilityUsecase instructorAvailabilityUsecase;
  final GetAvalabilityUsecase getAvalabilityUsecase;
  final DestroyAvailabilityTimeUsecase destroyAvailabilityTimeUsecase;

  bool isFreeDay = false;
  bool isOverlap = false;
  int startTimeIndex = 0;

  List<List<ScheduleRow>> dayAppointmentList = List.generate(7, (_) => []);
  List<DayAvailabilityToJson> availability = [];
  InstructorAvailabilityEntities? instructorAvailabilityEntities;
  GetAvailabilityEntities? getAvailablityEntities;
  DestroyAvailabilityTimeEntities? destroyAvailabilityTimeEntities;

  void changeFreeDayState() {
    isFreeDay = !isFreeDay;
    emit(ChangeFreeDayState());
  }

  List<List<Widget>> fillDayList(int dayIndex,
      int index,
      BuildContext context, {
        VoidCallback? onStartTimeTap,
        VoidCallback? onEndTimeTap,
        bool isEditable = true,
      }) {
    final timeSlots = generateTimeSlots24Hour();

    final scheduleRow = ScheduleRow(
      overlapValidation: false,
      isValid: true,
      index: index,
      dayIndex: dayIndex,
      startTime: timeSlots[startTimeIndex + 2],
      endTime: timeSlots[startTimeIndex + 4],
      isEditable: isEditable,
    );

    if (dayIndex >= 0 && dayIndex < 7) {
      dayAppointmentList[dayIndex].add(scheduleRow);
      emit(AddToList());
    }

    validateAllOverlap();
    return dayAppointmentList;
  }

  void updateStartTime(int dayIndex, int index, String time) {
    dayAppointmentList[dayIndex][index].startTime = time;
    validateAllOverlap();
    emit(EditStartTime());
  }

  void updateEndTime(int dayIndex, int index, String time) {
    dayAppointmentList[dayIndex][index].endTime = time;
    validateAllOverlap();
    emit(EditEndTime());
  }

  void removeItem(int dayIndex, int index) {
    dayAppointmentList[dayIndex].removeAt(index);
    validateAllOverlap();
    emit(RemoveFromList());
  }

  void changeStartTimeIndex(int index) {
    startTimeIndex = index;
    emit(ChangeStartTimeIndex());
  }

  void updateOverLap(bool value) {
    isOverlap = value;
    log("isOverlap: $isOverlap");
  }

  void validateAllOverlap() {
    bool hasAnyOverlap = false;

    for (int dayIndex = 0; dayIndex < dayAppointmentList.length; dayIndex++) {
      final slots = dayAppointmentList[dayIndex];

      for (int i = 0; i < slots.length; i++) {
        final startI = _toMinutes(slots[i].startTime ?? "00:00");
        final endI = _toMinutes(slots[i].endTime ?? "00:00");

        for (int j = i + 1; j < slots.length; j++) {
          final startJ = _toMinutes(slots[j].startTime ?? "00:00");
          final endJ = _toMinutes(slots[j].endTime ?? "00:00");

          if ((startI < endJ) && (startJ < endI)) {
            hasAnyOverlap = true;
            break;
          }
        }
        if (hasAnyOverlap) break;
      }
      if (hasAnyOverlap) break;
    }

    updateOverLap(hasAnyOverlap);
    emit(UpdateOverLapState());
  }

  int _toMinutes(String time) {
    final parts = time.split(":");
    final hours = int.tryParse(parts[0]) ?? 0;
    final minutes = int.tryParse(parts[1]) ?? 0;
    return hours * 60 + minutes;
  }

  void fillAvailability() {
    availability.clear();
    for (int i = 0; i < dayAppointmentList.length; i++) {
      if (dayAppointmentList[i].isNotEmpty) {
        final slots = dayAppointmentList[i].map((row) {
          return TimeSlotToJson(
            startTime: row.startTime ?? "00:00",
            endTime: row.endTime ?? "00:00",
          );
        }).toList();

        availability.add(
          DayAvailabilityToJson(
            day: WeekDaysEnum.values[i].requestValue,
            timeSlots: slots,
          ),
        );
      }
    }
  }

  Future<void> instructorAvailabilty() async {
    emit(InstructorAvailabilityLoadingState());

    final result = await instructorAvailabilityUsecase.call(
      parameter: InstructorAvailabilityParameters(
        data: PostAvailabilityTimeDataToJson(
          availability: availability,
          instructorId: loginData?.id ?? 0,
        ),
      ),
    );

    result.fold(
          (failure) => emit(InstructorAvailabilityErrorState(failure.message)),
          (data) {
        instructorAvailabilityEntities = data;
        emit(InstructorAvailabilitySuccessState());
      },
    );
  }

  void sendAvailabilityData() {
    fillAvailability();
    instructorAvailabilty();
  }

  Future<void> getAvailability(BuildContext context) async {
    getAvailabilityLoading = true;
    emit(GetAvalabilityLoadingState());

    final result = await getAvalabilityUsecase.call(parameter: NoParameter());

    result.fold(
          (failure) {
        getAvailabilityLoading = false;
        emit(GetAvalabilityErrorState(failure.message));
        delightfulToast(message: failure.message, context: context);
      },
          (data) {
        getAvailabilityLoading = false;
        getAvailablityEntities = data;
        emit(GetAvalabilitySuccessState());
      },
    );
  }

  bool getAvailabilityLoading = false;

  void destroyAvailabilityTime() {
    destroyAvailabilityTimeUsecase
        .call(parameter: DestroyAvailabilityTimeParameters(timeSlotId: 2))
        .then((result) {
      result.fold(
            (failure) =>
            emit(DestroyAvailabilityTimeErrorState(failure.message)),
            (data) {
          destroyAvailabilityTimeEntities = data;
          emit(DestroyAvailabilityTimeSuccessState());
        },
      );
    });
  }

  /// ✅ Initialize dayAppointmentList from API data
  /// Call this method before navigating to edit screen
  void initializeDayAppointmentListFromApi() {
    if (getAvailablityEntities?.data == null) return;

    final availabilityData = getAvailablityEntities!.data!;

    // Clear existing list to avoid duplicates
    dayAppointmentList.clear();

    // Map to get data for each day (0=Saturday, 1=Sunday, etc.)
    final daysMap = {
      0: availabilityData.saturday ?? [],
      1: availabilityData.sunday ?? [],
      2: availabilityData.monday ?? [],
      3: availabilityData.tuesday ?? [],
      4: availabilityData.wednesday ?? [],
      5: availabilityData.thursday ?? [],
      6: availabilityData.friday ?? [],
    };

    // Fill dayAppointmentList with existing appointments
    for (int i = 0; i < 7; i++) {
      final daySlots = daysMap[i] ?? [];

      if (daySlots.isEmpty) {
        // Empty day - no appointments
        dayAppointmentList.add([]);
      } else {
        // Convert API slots to ScheduleRow widgets
        final appointments = daySlots.asMap().entries.map((entry) {
          final slotIndex = entry.key;
          final slot = entry.value;

          return ScheduleRow(
            isValid: true,
            overlapValidation: false,
            index: slotIndex,
            dayIndex: i,
            startTime: slot.startTime?.substring(0, 5) ?? "00:00",
            endTime: slot.endTime?.substring(0, 5) ?? "00:00",
            isEditable: true,
          );
        }).toList();

        dayAppointmentList.add(appointments);
      }
    }

    validateAllOverlap();

    emit(InitializeDayAppointmentListFromApiState()); // Update UI
  }
}