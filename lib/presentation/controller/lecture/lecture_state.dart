abstract class LectureState {}

class LectureInitial extends LectureState {}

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
