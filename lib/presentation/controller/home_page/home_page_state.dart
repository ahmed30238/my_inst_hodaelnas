import 'package:eazifly/domain/entities/get_my_sessions.dart';

abstract class HomePageState {}

class HomePageInitial extends HomePageState {}

class GetSessionsErrorState extends HomePageState {
  final String errorMessage;

  GetSessionsErrorState({required this.errorMessage});
}

class GetSessionsSuccessState extends HomePageState {
  final GetMySessionsEntity? getMySessionsEntities;

  GetSessionsSuccessState({required this.getMySessionsEntities});
}

class GetSessionsLoadingState extends HomePageState {}

class GetQuestionsSuccessState extends HomePageState {}

//!  ################# Question States #################
class GetQuestionsErrorState extends HomePageState {
  final String errorMessage;

  GetQuestionsErrorState({required this.errorMessage});
}

class GetQuestionsLoadingState extends HomePageState {}

// class PostQuestionsSuccessState extends HomePageState {}

// class PostQuestionsErrorState extends HomePageState {
//   final String errorMessage;

//   PostQuestionsErrorState({required this.errorMessage});
// }

// class PostQuestionsLoadingState extends HomePageState {}

class GetProgramQuestionsSuccessState extends HomePageState {}

class GetProgramQuestionsErrorState extends HomePageState {
  final String errorMessage;

  GetProgramQuestionsErrorState({required this.errorMessage});
}

class GetProgramQuestionsLoadingState extends HomePageState {}
class UpdateFcmTokenSuccessState extends HomePageState {}

class UpdateFcmTokenErrorState extends HomePageState {
  final String errorMessage;

  UpdateFcmTokenErrorState({required this.errorMessage});
}

class UpdateFcmTokenLoadingState extends HomePageState {}

// class UpdateQuestionsLoadingState extends HomePageState {}

// class UpdateQuestionsErrorState extends HomePageState {
//   final String errorMessage;

//   UpdateQuestionsErrorState({required this.errorMessage});
// }

// class UpdateQuestionsSuccessState extends HomePageState {}
class CheckChatSuccessState extends HomePageState {}

class CheckChatErrorState extends HomePageState {
  final String errorMessage;

  CheckChatErrorState({required this.errorMessage});
}

class CheckChatLoadingState extends HomePageState {}