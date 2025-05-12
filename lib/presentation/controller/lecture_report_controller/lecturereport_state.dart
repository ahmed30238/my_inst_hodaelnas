abstract class LecturereportState {}

class LecturereportInitial extends LecturereportState {}

class IncrementStepperIndexState extends LecturereportState {}

class UpdateRateState extends LecturereportState {}

class ToggleAddAssignmentState extends LecturereportState {}
class PostSessionAssignmentErrorState extends LecturereportState {
  final String errorMessage;

  PostSessionAssignmentErrorState({required this.errorMessage});
}

class PostSessionAssignmentSuccessState extends LecturereportState {}

class PostSessionAssignmentLoadingState extends LecturereportState {}