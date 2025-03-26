import 'package:eazifly/domain/entities/get_my_sessions.dart';

abstract class HomePageState {}

class HomePageInitial extends HomePageState {}

class GetSessionsErrorState extends HomePageState {
  final String errorMessage;

  GetSessionsErrorState({required this.errorMessage});
}

class GetSessionsSuccessState extends HomePageState {
  final GetMySessionsEntities? getMySessionsEntities;

  GetSessionsSuccessState({required this.getMySessionsEntities});
}

class GetSessionsLoadingState extends HomePageState {}
class GetQuestionsSuccessState extends HomePageState {}
class GetQuestionsErrorState extends HomePageState {
  final String errorMessage;

  GetQuestionsErrorState({required this.errorMessage});
}
class GetQuestionsLoadingState extends HomePageState {}
