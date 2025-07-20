import 'package:eazifly/domain/entities/get_my_sessions.dart';

abstract class AppintmentsState {
  const AppintmentsState();
}

class AppintmentsInitial extends AppintmentsState {}

class ChangeCalIndexState extends AppintmentsState {}

class GetSessionsSuccessState extends AppintmentsState {
  final GetMySessionsEntity getMySessionsEntities;
  final bool hasMoreData;

  GetSessionsSuccessState({
    required this.getMySessionsEntities,
    this.hasMoreData = false,
  });
}
class GetSessionsErrorState extends AppintmentsState {
  final String error;

  GetSessionsErrorState({required this.error});
}

class GetSessionsLoadingState extends AppintmentsState {}

class IncrementCalIndexState extends AppintmentsState {}

class DecrementCalIndexState extends AppintmentsState {}
