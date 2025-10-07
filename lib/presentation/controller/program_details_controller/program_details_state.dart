abstract class ProgramDetailsState {}

class CoureseInitial extends ProgramDetailsState {}

class ChangeTabparState extends ProgramDetailsState {}

class GetProgramDetailsSuccessState extends ProgramDetailsState {}

class GetProgramDetailsErrorState extends ProgramDetailsState {
  final String errorMessage;

  GetProgramDetailsErrorState({required this.errorMessage});
}

class FetProgramDetailsLoadingState extends ProgramDetailsState {}

class GetSessionUsingProgramIdSuccessState extends ProgramDetailsState {}

class GetSessionUsingProgramIdErrorState extends ProgramDetailsState {
  final String errorMessage;

  GetSessionUsingProgramIdErrorState({required this.errorMessage});
}

class GetSessionUsingProgramIdLoadingState extends ProgramDetailsState {}

class GetProgramQuizzesUsingProgramIdSuccessState extends ProgramDetailsState {}

class GetProgramUsersSuccessState extends ProgramDetailsState {}

class GetProgramUsersErrorState extends ProgramDetailsState {
  final String errorMessage;

  GetProgramUsersErrorState({required this.errorMessage});
}

class GetProgramUsersLoadingState extends ProgramDetailsState {}

class GetProgramQuizzesUsingProgramIdErrorState extends ProgramDetailsState {
  final String errorMessage;

  GetProgramQuizzesUsingProgramIdErrorState({required this.errorMessage});
}

class GetProgramQuizzesUsingProgramIdLoadingState extends ProgramDetailsState {}

// class FetchingDataState extends ProgramDetailsState {}
class GetSessionsLoadMoreState extends ProgramDetailsState {}

class GetProgramSessionsLoadMoreErrorState extends ProgramDetailsState {
  final String errorMessage;

  GetProgramSessionsLoadMoreErrorState({
    required this.errorMessage
  });
}
