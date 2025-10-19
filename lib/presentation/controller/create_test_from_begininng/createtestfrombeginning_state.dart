abstract class CreatetestfrombeginningState {}

class CreatetestfrombeginningInitial extends CreatetestfrombeginningState {}

class ChangeIndexState extends CreatetestfrombeginningState {}

class ChangeDifficultyRateIndexState extends CreatetestfrombeginningState {}

class DecrementMultipleChoiceCountState extends CreatetestfrombeginningState {}

class IncrementMultipleChoiceCountState extends CreatetestfrombeginningState {}

class GetQuestionsErrorState extends CreatetestfrombeginningState {
  final String errorMessage;

  GetQuestionsErrorState({required this.errorMessage});
}

class SelectedUsersIdsState extends CreatetestfrombeginningState {}

class CheckBoxValState extends CreatetestfrombeginningState {}

class GetQuestionsLoadingState extends CreatetestfrombeginningState {}

class ChangeIsAllCheckedState extends CreatetestfrombeginningState {}

class DeleteQuestionState extends CreatetestfrombeginningState {}

class ChangeMultiOptionsIndexState extends CreatetestfrombeginningState {}

class PostQuestionsSuccessState extends CreatetestfrombeginningState {}

class PostQuestionsErrorState extends CreatetestfrombeginningState {
  final String errorMessage;

  PostQuestionsErrorState({required this.errorMessage});
}

class PostQuestionsLoadingState extends CreatetestfrombeginningState {}

class GetProgramQuestionsSuccessState extends CreatetestfrombeginningState {}

class GetProgramQuestionsErrorState extends CreatetestfrombeginningState {
  final String errorMessage;

  GetProgramQuestionsErrorState({required this.errorMessage});
}

class GetProgramQuestionsLoadingState extends CreatetestfrombeginningState {}

class UpdateQuestionsLoadingState extends CreatetestfrombeginningState {}

class UpdateQuestionsErrorState extends CreatetestfrombeginningState {
  final String errorMessage;

  UpdateQuestionsErrorState({required this.errorMessage});
}

class UpdateQuestionsSuccessState extends CreatetestfrombeginningState {}

class ChangePageIndexState extends CreatetestfrombeginningState {}

class ChangeAppBarState extends CreatetestfrombeginningState {}

class ClearAfterPostQuestion extends CreatetestfrombeginningState {}

class ChangeTrueFalseSolIndexIndexState extends CreatetestfrombeginningState {}

class FillQuestionAndOptionsState extends CreatetestfrombeginningState {}

class QuestionChangedState extends CreatetestfrombeginningState {}

class QuestionAddedState extends CreatetestfrombeginningState {}

class QuestionUpdatedState extends CreatetestfrombeginningState {}

class ChangeStepperInexState extends CreatetestfrombeginningState {}

class IncrementStepperInexState extends CreatetestfrombeginningState {}

class DecrementStepperInexState extends CreatetestfrombeginningState {}

class PostQuizWithNewQuestionSuccessState
    extends CreatetestfrombeginningState {}

class PostQuizWithNewQuestionErrorState extends CreatetestfrombeginningState {
  final String errorMessage;

  PostQuizWithNewQuestionErrorState({required this.errorMessage});
}

class PostQuizWithNewQuestionLoadingState
    extends CreatetestfrombeginningState {}

class ChangeQuestionIndex extends CreatetestfrombeginningState {}

class GetProgramUsersSuccessState extends CreatetestfrombeginningState {}

class GetProgramUsersErrorState extends CreatetestfrombeginningState {
  final String errorMessage;

  GetProgramUsersErrorState({required this.errorMessage});
}

class GetProgramUsersLoadingState extends CreatetestfrombeginningState {}
