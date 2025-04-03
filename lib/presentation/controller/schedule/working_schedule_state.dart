abstract class WorkingScheduleState {}

class WorkingScheduleInitial extends WorkingScheduleState {}

class ChangeFreeDayState extends WorkingScheduleState {}

class AddToList extends WorkingScheduleState {}

class RemoveFromList extends WorkingScheduleState {}

class ChangeStartTimeIndex extends WorkingScheduleState {}

class EditStartTime extends WorkingScheduleState {}

class EditEndTime extends WorkingScheduleState {}
