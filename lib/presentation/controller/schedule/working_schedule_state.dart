abstract class WorkingScheduleState {}

class WorkingScheduleInitial extends WorkingScheduleState {}

class ChangeFreeDayState extends WorkingScheduleState {}

class AddToList extends WorkingScheduleState {}

class RemoveFromList extends WorkingScheduleState {}

class ChangeStartTimeIndex extends WorkingScheduleState {}

class UpdateOverLapState extends WorkingScheduleState {}

class AvailabilityLoaded extends WorkingScheduleState {}

class EditStartTime extends WorkingScheduleState {}

class EditEndTime extends WorkingScheduleState {}

class DestroyAvailabilityTimeErrorState extends WorkingScheduleState {
  final String error;

  DestroyAvailabilityTimeErrorState(this.error);
}

class DestroyAvailabilityTimeSuccessState extends WorkingScheduleState {}

class InstructorAvailabilityErrorState extends WorkingScheduleState {
  final String error;

  InstructorAvailabilityErrorState(this.error);
}

class InstructorAvailabilityLoadingState extends WorkingScheduleState {}

class InstructorAvailabilitySuccessState extends WorkingScheduleState {}

class GetAvalabilityErrorState extends WorkingScheduleState {
  final String error;

  GetAvalabilityErrorState(this.error);
}

class GetAvalabilityLoadingState extends WorkingScheduleState {}

class GetAvalabilitySuccessState extends WorkingScheduleState {}

class InitializeDayAppointmentListFromApiState extends WorkingScheduleState {}
