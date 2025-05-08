abstract class AppintmentsState {
  const AppintmentsState();
}

class AppintmentsInitial extends AppintmentsState {}

class ChangeCalIndexState extends AppintmentsState {}

class GetSessionsSuccessState extends AppintmentsState {}

class GetSessionsErrorState extends AppintmentsState {
  final String error;

  GetSessionsErrorState({required this.error});
}

class GetSessionsLoadingState extends AppintmentsState {}

class IncrementCalIndexState extends AppintmentsState {}

class DecrementCalIndexState extends AppintmentsState {}
