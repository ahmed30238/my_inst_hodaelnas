abstract class ProgramsState {}

class ProgramsInitial extends ProgramsState {}

class GetProgramsSuccessState extends ProgramsState {}

class GetProgramsErrorState extends ProgramsState {
  final String errorMessage;

  GetProgramsErrorState({required this.errorMessage});
}

class GetProgramsLoadingState extends ProgramsState {}
