abstract class LectureState {}

class LectureInitial extends LectureState {}

class TabIndexState extends LectureState {
  final int currentIndex;
  TabIndexState({required this.currentIndex});
}

class ChangeInstructorRateState extends LectureState {}

class IncrementUserIndexState extends LectureState {}

class TitleSelectedState extends LectureState {}

class GamesFilteredState extends LectureState {}

class DecrementUserIndexState extends LectureState {}

class CancelReasonIndexState extends LectureState {}

class GetReportQuestionsSuccessState extends LectureState {}

class GetReportQuestionsErrorState extends LectureState {
  final String errorMessage;

  GetReportQuestionsErrorState({required this.errorMessage});
}

class GetReportQuestionsLoadingState extends LectureState {}

class ChangeCheckedContentValueState extends LectureState {}

class GetSessionDetailsErrorState extends LectureState {
  final String errorMessage;

  GetSessionDetailsErrorState({required this.errorMessage});
}

class AddSessionContentAfterSessionLoadingState extends LectureState {}

class GetSessionDetailsLoadingState extends LectureState {}

class AddSessionContentAfterSessionSuccessState extends LectureState {}

class GetGamesLoadingState extends LectureState {}

class GetProgramQuizzesUsingProgramIdLoadingMoreErrorState
    extends LectureState {
  final String errorMessage;

  GetProgramQuizzesUsingProgramIdLoadingMoreErrorState({
    required this.errorMessage,
  });
}

class GetSessionContentUsingSessionIdErrorState extends LectureState {
  final String errorMessage;

  GetSessionContentUsingSessionIdErrorState({required this.errorMessage});
}

class GetSessionReportsLoadingState extends LectureState {}

class AddSessionContentAfterSessionErrorState extends LectureState {
  final String errorMessage;

  AddSessionContentAfterSessionErrorState({required this.errorMessage});
}

class GetGamesSuccessState extends LectureState {}

class GetSessionContentUsingSessionIdLoadingMoreErrorState
    extends LectureState {
  final String errorMessage;

  GetSessionContentUsingSessionIdLoadingMoreErrorState({
    required this.errorMessage,
  });
}

class GetUserFeedbackLoadingMoreErrorState extends LectureState {
  final String errorMessage;

  GetUserFeedbackLoadingMoreErrorState({required this.errorMessage});
}

class GetProgramQuizzesUsingProgramIdLoadingState extends LectureState {}

class GetSessionUsingProgramIdErrorState extends LectureState {
  final String errorMessage;

  GetSessionUsingProgramIdErrorState({required this.errorMessage});
}

class GetSessionReportsLoadingMoreState extends LectureState {}

class GetSessionContentUsingSessionIdLoadingState extends LectureState {}

class GetSessionUsingProgramIdLoadingMoreErrorState extends LectureState {
  final String errorMessage;

  GetSessionUsingProgramIdLoadingMoreErrorState({required this.errorMessage});
}

class GetProgramQuestionsErrorState extends LectureState {
  final String errorMessage;

  GetProgramQuestionsErrorState({required this.errorMessage});
}

class GetSessionUsingProgramIdLoadingMoreState extends LectureState {}

class GetUserFeedbackLoadingState extends LectureState {}

class GetUserFeedbackLoadingMoreState extends LectureState {}

class GetGamesErrorState extends LectureState {
  final String errorMessage;

  GetGamesErrorState({required this.errorMessage});
}

class GetSessionAssignmentsLoadingState extends LectureState {}

class GetProgramQuestionsSuccessState extends LectureState {}

class GetGamesLoadingMoreErrorState extends LectureState {
  final String errorMessage;

  GetGamesLoadingMoreErrorState({required this.errorMessage});
}

class GetSessionAssignmentsErrorState extends LectureState {
  final String errorMessage;

  GetSessionAssignmentsErrorState({required this.errorMessage});
}

class GetGamesLoadingMoreState extends LectureState {}

class GetSessionContentUsingSessionIdLoadingMoreState extends LectureState {}

class GetSessionContentUsingSessionIdSuccessState extends LectureState {}

class GetUserFeedbackSuccesState extends LectureState {}

class GetSessionReportsSuccessState extends LectureState {}

class GetSessionUsingProgramIdLoadingState extends LectureState {}

class GetProgramQuizzesUsingProgramIdErrorState extends LectureState {
  final String errorMessage;

  GetProgramQuizzesUsingProgramIdErrorState({required this.errorMessage});
}

class GetSessionAssignmentsLoadingMoreState extends LectureState {}

class GetProgramQuizzesUsingProgramIdLoadingMoreState extends LectureState {}

class GetSessionUsingProgramIdSuccessState extends LectureState {}

class GetSessionReportsLoadingMoreErrorState extends LectureState {
  final String errorMessage;

  GetSessionReportsLoadingMoreErrorState({required this.errorMessage});
}

class GetProgramQuizzesUsingProgramIdSuccessState extends LectureState {}

class GetSessionDetailsSuccessState extends LectureState {}

class GetSessionAssignmentsLoadingMoreErrorState extends LectureState {
  final String errorMessage;

  GetSessionAssignmentsLoadingMoreErrorState({required this.errorMessage});
}

class GetSessionAssignmentsSuccessState extends LectureState {}

class GetUserFeedbackErrorState extends LectureState {
  final String errorMessage;

  GetUserFeedbackErrorState({required this.errorMessage});
}

class GetProgramQuestionsLoadingState extends LectureState {}

class GetSessionReportsErrorState extends LectureState {
  final String errorMessage;

  GetSessionReportsErrorState({required this.errorMessage});
}

class GetGamesCategoriesLoadingMoreState extends LectureState {}

class GetGamesCategoriesLoadingState extends LectureState {}

class GetGamesCategoriesSuccessState extends LectureState {}

class GetGamesCategoriesErrorState extends LectureState {
  final String errorMessage;

  GetGamesCategoriesErrorState({required this.errorMessage});
}

class GetGamesCategoriesLoadingMoreErrorState extends LectureState {
  final String errorMessage;

  GetGamesCategoriesLoadingMoreErrorState({required this.errorMessage});
}

class CategorySelectedState extends LectureState {}

class GetAllActivityFoldersLoadingState extends LectureState {}

class GetAllActivityFoldersSuccessState extends LectureState {}

class GetAllActivityFoldersErrorState extends LectureState {
  final String error;

  GetAllActivityFoldersErrorState(this.error);
}

class GetFolderByIdLoadingState extends LectureState {}

class GetFolderByIdSuccessState extends LectureState {}

class GetFolderByIdErrorState extends LectureState {
  final String error;

  GetFolderByIdErrorState(this.error);
}

class GetActivityByIdLoadingState extends LectureState {}

class GetActivityByIdSuccessState extends LectureState {}

class GetActivityByIdErrorState extends LectureState {
  final String error;

  GetActivityByIdErrorState(this.error);
}

class NavigateToFolderState extends LectureState {}

class NavigateBackFolderState extends LectureState {}

class InitRootFolderState extends LectureState {}

class AssignUserToActivityLoadingState extends LectureState {}

class AssignUserToActivitySuccessState extends LectureState {}

class AssignUserToActivityErrorState extends LectureState {
  final String error;

  AssignUserToActivityErrorState(this.error);
}

class SearchActivityAndFoldersLoadingState extends LectureState {}

class SearchActivityAndFoldersSuccessState extends LectureState {}

class SearchActivityAndFoldersErrorState extends LectureState {
  final String error;

  SearchActivityAndFoldersErrorState(this.error);
}

class GetFlashCardByIdLoadingState extends LectureState {}

class GetFlashCardByIdSuccessState extends LectureState {}

class GetFlashCardByIdErrorState extends LectureState {
  final String error;

  GetFlashCardByIdErrorState(this.error);
}

class GetAllFlashCardsLoadingState extends LectureState {}

class GetAllFlashCardsSuccessState extends LectureState {}

class GetAllFlashCardsErrorState extends LectureState {
  final String error;

  GetAllFlashCardsErrorState(this.error);
}

class GetWordWallByIdLoadingState extends LectureState {}

class GetWordWallByIdSuccessState extends LectureState {}

class GetWordWallByIdErrorState extends LectureState {
  final String error;

  GetWordWallByIdErrorState(this.error);
}
class GetMediaByIdLoadingState extends LectureState {}

class GetMediaByIdSuccessState extends LectureState {}

class GetMediaByIdErrorState extends LectureState {
  final String error;

  GetMediaByIdErrorState(this.error);
}
