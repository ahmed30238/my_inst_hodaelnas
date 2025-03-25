abstract class StudentsState {}

class StudentsInitial extends StudentsState {}

class InitControllerState extends StudentsState {}

class ChangeTextColorState extends StudentsState {}

class ChangeNextLectState extends StudentsState {}

class GetMyStudentsSuccessState extends StudentsState {}

class GetMyStudentsErrorState extends StudentsState {
  final String errorMessage;

  GetMyStudentsErrorState({required this.errorMessage});
}

class GetMyStudentsLoadingState extends StudentsState {}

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

class Update extends StudentsState {}
