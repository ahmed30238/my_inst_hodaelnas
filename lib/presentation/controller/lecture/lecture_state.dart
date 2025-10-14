abstract class LectureState {}

class LectureInitial extends LectureState {}

class DecrementUserIndexState extends LectureState {}

class IncrementUserIndexState extends LectureState {}

class TabIndexState extends LectureState {}

class CancelReasonIndexState extends LectureState {}

class GetProgramQuestionsLoadingState extends LectureState {}

class GetProgramQuestionsErrorState extends LectureState {
  final String errorMessage;

  GetProgramQuestionsErrorState({required this.errorMessage});
}

class GetProgramQuestionsSuccessState extends LectureState {}

class GetSessionDetailsLoadingState extends LectureState {}

class GetSessionDetailsErrorState extends LectureState {
  final String errorMessage;

  GetSessionDetailsErrorState({required this.errorMessage});
}

class GetSessionDetailsSuccessState extends LectureState {}

class GetSessionAssignmentsLoadingState extends LectureState {}

class GetSessionAssignmentsSuccessState extends LectureState {}

class GetSessionAssignmentsErrorState extends LectureState {
  final String errorMessage;

  GetSessionAssignmentsErrorState({required this.errorMessage});
}

class GetSessionReportsLoadingState extends LectureState {}

class GetSessionReportsSuccessState extends LectureState {}

class GetSessionReportsErrorState extends LectureState {
  final String errorMessage;

  GetSessionReportsErrorState({required this.errorMessage});
}

class GetProgramQuizzesUsingProgramIdLoadingState extends LectureState {}

class GetProgramQuizzesUsingProgramIdSuccessState extends LectureState {}

class GetProgramQuizzesUsingProgramIdErrorState extends LectureState {
  final String errorMessage;

  GetProgramQuizzesUsingProgramIdErrorState({required this.errorMessage});
}

class GetSessionUsingProgramIdLoadingState extends LectureState {}

class GetSessionUsingProgramIdSuccessState extends LectureState {}

class GetSessionUsingProgramIdErrorState extends LectureState {
  final String errorMessage;

  GetSessionUsingProgramIdErrorState({required this.errorMessage});
}

class GetUserFeedbackSuccesState extends LectureState {}

class GetUserFeedbackErrorState extends LectureState {
  final String errorMessage;

  GetUserFeedbackErrorState({required this.errorMessage});
}

class GetUserFeedbackLoadingState extends LectureState {}

class GetSessionContentUsingSessionIdLoadingState extends LectureState {}

class GetSessionContentUsingSessionIdSuccessState extends LectureState {}

class GetSessionContentUsingSessionIdErrorState extends LectureState {
  final String errorMessage;

  GetSessionContentUsingSessionIdErrorState({required this.errorMessage});
}

class ChangeCheckedContentValueState extends LectureState {}

class AddSessionContentAfterSessionLoadingState extends LectureState {}

class AddSessionContentAfterSessionSuccessState extends LectureState {}

class AddSessionContentAfterSessionErrorState extends LectureState {
  final String errorMessage;

  AddSessionContentAfterSessionErrorState({required this.errorMessage});
}

class GetGamesLoadingState extends LectureState {}

class GetGamesSuccessState extends LectureState {}

class GetGamesLoadingMoreState extends LectureState {}

class GetGamesLoadingMoreErrorState extends LectureState {
  final String errorMessage;

  GetGamesLoadingMoreErrorState({required this.errorMessage});
}

class GetGamesErrorState extends LectureState {
  final String errorMessage;

  GetGamesErrorState({required this.errorMessage});
}
