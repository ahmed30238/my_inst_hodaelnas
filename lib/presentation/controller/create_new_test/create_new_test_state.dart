abstract class CreateNewTestState {}

class CreateNewTestInitial extends CreateNewTestState {}

class ChangeStepperInexState extends CreateNewTestState {}

class SelectedUsersIdsState extends CreateNewTestState {}

class IncrementStepperInexState extends CreateNewTestState {}

class GetProgramUsersSuccessState extends CreateNewTestState {}

class GetProgramUsersErrorState extends CreateNewTestState {
  final String errorMessage;

  GetProgramUsersErrorState({required this.errorMessage});
}

class GetProgramUsersLoadingState extends CreateNewTestState {}

class GetProgramUsersLoadingMoreState extends CreateNewTestState {}

class GetProgramUsersLoadingMoreErrorState extends CreateNewTestState {
  final String errorMessage;

  GetProgramUsersLoadingMoreErrorState({required this.errorMessage});
}

class ChangeHardAverageInexState extends CreateNewTestState {}

class QuestionsbankInitial extends CreateNewTestState {}

class ChangeIndexState extends CreateNewTestState {}

class ChangeTrueFalseIndexState extends CreateNewTestState {}

class ChangeStepperIndexState extends CreateNewTestState {}

class DecrementStepperInexState extends CreateNewTestState {}

class CheckBoxValState extends CreateNewTestState {}

class ChangeIsAllCheckedState extends CreateNewTestState {}

class PostQuizLoadingState extends CreateNewTestState {}

class PostQuizSuccessState extends CreateNewTestState {}

class PostQuizErrorState extends CreateNewTestState {
  final String errorMessage;

  PostQuizErrorState({required this.errorMessage});
}

class RegenerateQuizLoadingState extends CreateNewTestState {}

class RegenerateQuizSuccessState extends CreateNewTestState {}

class SearchTypeChanged extends CreateNewTestState {
  final String type;

  SearchTypeChanged({required this.type});
}

class RegenerateQuizErrorState extends CreateNewTestState {
  final String errorMessage;

  RegenerateQuizErrorState({required this.errorMessage});
}
