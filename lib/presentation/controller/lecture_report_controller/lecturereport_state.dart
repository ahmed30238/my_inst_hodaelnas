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

class GetReportQuestionsErrorState extends LecturereportState {
  final String errorMessage;

  GetReportQuestionsErrorState({required this.errorMessage});
}

class GetReportQuestionsSuccessState extends LecturereportState {}

class GetReportQuestionsLoadingState extends LecturereportState {}

class GetReportQuestionsLoadingMoreState extends LecturereportState {}

class GetReportQuestionsLoadingMoreErrorState extends LecturereportState {
  final String errorMessage;

  GetReportQuestionsLoadingMoreErrorState({required this.errorMessage});
}

class PostSessionReportLoadingState extends LecturereportState {}

class PostSessionReportErrorState extends LecturereportState {
  final String errorMessage;

  PostSessionReportErrorState({required this.errorMessage});
}

class PostSessionReportSucessState extends LecturereportState {}

class UpdateDropdownAnswerState extends LecturereportState {}

class RateMeetingSessionLoadingState extends LecturereportState {}

class RateMeetingSessionSuccessState extends LecturereportState {}

class RateMeetingSessionErrorState extends LecturereportState {
  final String errorMessage;

  RateMeetingSessionErrorState({required this.errorMessage});
}

class GetRateOptionsLoadingState extends LecturereportState {}

class UpdateOptionsValueState extends LecturereportState {}

class AllSessionDataSubmittedSuccessState extends LecturereportState {}

class GetRateOptionsSuccessState extends LecturereportState {}

class GetRateOptionsErrorState extends LecturereportState {
  final String errorMessage;

  GetRateOptionsErrorState({required this.errorMessage});
}

class SessionDataSubmissionErrorState extends LecturereportState {
  final String errorMessage;

  SessionDataSubmissionErrorState({required this.errorMessage});
}
