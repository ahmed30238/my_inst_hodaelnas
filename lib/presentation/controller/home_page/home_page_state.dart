import 'package:eazifly/domain/entities/get_my_sessions.dart';

abstract class HomePageState {}

class HomePageInitial extends HomePageState {}

class GetSessionsErrorState extends HomePageState {
  final String errorMessage;

  GetSessionsErrorState({required this.errorMessage});
}

class GetSessionsSuccessState extends HomePageState {
final  GetMySessionsEntities? getMySessionsEntities;

  GetSessionsSuccessState({required this.getMySessionsEntities});
}

class GetSessionsLoadingState extends HomePageState {}
