abstract class TestsAndDeliveryState {}

class TestsAndDeliveryInitial extends TestsAndDeliveryState {}

class DecrementUserIndexState extends TestsAndDeliveryState {}

class ChangePageIndexState extends TestsAndDeliveryState {}

class DownLoadPdfSuccessState extends TestsAndDeliveryState {}

class DownLoadPdfLoadingState extends TestsAndDeliveryState {}

class DownLoadPdfErrorState extends TestsAndDeliveryState {}

class IncrementUserIndexState extends TestsAndDeliveryState {}

class ChangeControllerState extends TestsAndDeliveryState {}

class ChangeTapBarIndexState extends TestsAndDeliveryState {}

class GetUserAssignmentLoadingState extends TestsAndDeliveryState {}

class GetUserAssignmentSuccessState extends TestsAndDeliveryState {}

class GetUserAssignmentErrorState extends TestsAndDeliveryState {
  final String errorMessage;

  GetUserAssignmentErrorState({required this.errorMessage});
}

class GetHomeQuizzesLoadingState extends TestsAndDeliveryState {}

class GetHomeQuizzesSuccessState extends TestsAndDeliveryState {}

class GetHomeQuizzesErrorState extends TestsAndDeliveryState {
  final String errorMessage;

  GetHomeQuizzesErrorState({required this.errorMessage});
}

class GetQuizLoadingState extends TestsAndDeliveryState {}

class GetQuizSuccessState extends TestsAndDeliveryState {}

class GetQuizErrorState extends TestsAndDeliveryState {
  final String errorMessage;

  GetQuizErrorState({required this.errorMessage});
}

class GetHomeQuizzesLoadingMoreState extends TestsAndDeliveryState {}

class GetHomeQuizzesLoadMoreSuccessState extends TestsAndDeliveryState {}

class GetHomeQuizzesLoadMoreErrorState extends TestsAndDeliveryState {
  final String errorMessage;
  GetHomeQuizzesLoadMoreErrorState({required this.errorMessage});
}

// Quiz Users Answer States
class ChangeCurrentStudentIndexState extends TestsAndDeliveryState {}

class GetQuizUsersAnswerLoadingState extends TestsAndDeliveryState {}

class GetQuizUsersAnswerSuccessState extends TestsAndDeliveryState {}

class GetQuizUsersAnswerErrorState extends TestsAndDeliveryState {
  final String message;
  GetQuizUsersAnswerErrorState(this.message);
}
