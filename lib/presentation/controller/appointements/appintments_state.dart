abstract class AppointmentsState {
  const AppointmentsState();
}

class AppointmentsInitial extends AppointmentsState {}

class ChangeCalIndexState extends AppointmentsState {}

class GetSessionsLoadMoreState extends AppointmentsState {}

class GetSessionsLoadMoreErrorState extends AppointmentsState {
  final String errorMessage;

  GetSessionsLoadMoreErrorState({required this.errorMessage});
}

class GetSessionsSuccessState extends AppointmentsState {
  GetSessionsSuccessState();
}

class GetSessionsErrorState extends AppointmentsState {
  final String error;

  GetSessionsErrorState({required this.error});
}

class GetSessionsLoadingState extends AppointmentsState {}

class IncrementCalIndexState extends AppointmentsState {}

class DecrementCalIndexState extends AppointmentsState {}
