abstract class CancelationRequestsState {}

class CancelationRequestsInitial extends CancelationRequestsState {}

class ChangeTapbarState extends CancelationRequestsState {}

// Cancelation Requests States
class GetCancelationRequestsLoadingState extends CancelationRequestsState {}

class GetCancelationRequestsSuccessState extends CancelationRequestsState {}

class GetCancelationRequestsErrorState extends CancelationRequestsState {
  final String message;
  GetCancelationRequestsErrorState(this.message);
}
