
abstract class ProgramDetailsState{}

class CoureseInitial extends ProgramDetailsState {}
class ChangeTabparState extends ProgramDetailsState {}
class GetProgramDetailsSuccessState extends ProgramDetailsState {}
class GetProgramDetailsErrorState extends ProgramDetailsState {
  final String errorMessage;

  GetProgramDetailsErrorState({required this.errorMessage});

}
class FetProgramDetailsLoadingState extends ProgramDetailsState {}
