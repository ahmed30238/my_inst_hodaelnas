abstract class StudentsState {}

class StudentsInitial extends StudentsState {}

class InitControllerState extends StudentsState {}

class ChangeTextColorState extends StudentsState {}

class ChangeNextLectState extends StudentsState {}

class GetSessionReportsLoadingState extends StudentsState {}

class GetSessionReportsLoadingMoreState extends StudentsState {}

class GetSessionReportsLoadingMoreErrorState extends StudentsState {
  final String errorMessage;

  GetSessionReportsLoadingMoreErrorState({required this.errorMessage});
}

class GetSessionReportsSuccessState extends StudentsState {}

class GetSessionReportsErrorState extends StudentsState {
  final String errorMessage;

  GetSessionReportsErrorState({required this.errorMessage});
}

class GetMyStudentsSuccessState extends StudentsState {}

class GetMyStudentsErrorState extends StudentsState {
  final String errorMessage;

  GetMyStudentsErrorState({required this.errorMessage});
}

class GetMyStudentsLoadingState extends StudentsState {}

class ChangeIsReadNoteState extends StudentsState {}

class GetUserProfileSuccessState extends StudentsState {}

class GetUserProfileErrorState extends StudentsState {
  final String errorMessage;

  GetUserProfileErrorState({required this.errorMessage});
}

class GetUserProfileLoadingState extends StudentsState {}

class GetUserFeedbackSuccesState extends StudentsState {}

class GetUserFeedbackErrorState extends StudentsState {
  final String errorMessage;

  GetUserFeedbackErrorState({required this.errorMessage});
}

class GetUserFeedbackLoadingState extends StudentsState {}

class GetUserSessionsSuccesState extends StudentsState {}

class GetUserSessionsErrorState extends StudentsState {
  final String errorMessage;

  GetUserSessionsErrorState({required this.errorMessage});
}

class GetUserSessionsLoadingState extends StudentsState {}

class GetUserQuizzesSuccessState extends StudentsState {}

class GetUserQuizzesErrorState extends StudentsState {
  final String errorMessage;

  GetUserQuizzesErrorState({required this.errorMessage});
}

class GetUserQuizzesLoadingState extends StudentsState {}

class GetStudentAssignmentSuccessState extends StudentsState {}

class GetStudentAssignmentErrorState extends StudentsState {
  final String errorMessage;

  GetStudentAssignmentErrorState({required this.errorMessage});
}

class GetStudentAssignmentLoadingState extends StudentsState {}

class MakeFeedBackReadSuccessState extends StudentsState {}

class MakeFeedBackReadErrorState extends StudentsState {
  final String errorMessage;

  MakeFeedBackReadErrorState({required this.errorMessage});
}

class MakeFeedBackReadLoadingState extends StudentsState {}

class FetchingDataState extends StudentsState {}

class GetReportQuestionsLoadingState extends StudentsState {}

class GetReportQuestionsErrorState extends StudentsState {
  final String errorMessage;

  GetReportQuestionsErrorState({required this.errorMessage});
}

class GetReportQuestionsSuccessState extends StudentsState {}

class GetUserSessionsLoadMoreState extends StudentsState {}

class GetMyStudentsLoadingMoreState extends StudentsState {}

class ChangeStudentSearchType extends StudentsState {
  final String type;

  ChangeStudentSearchType({required this.type});
}

class GetMyStudentsLoadingMoreErrorState extends StudentsState {
  final String errorMessage;

  GetMyStudentsLoadingMoreErrorState({required this.errorMessage});
}

class GetUserSessionsLoadMoreErrorState extends StudentsState {
  final String errorMessage;

  GetUserSessionsLoadMoreErrorState({required this.errorMessage});
}
