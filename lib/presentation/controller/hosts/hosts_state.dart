abstract class HostsState {}

class HostsInitial extends HostsState {}

//! UI States
class AddToLinksState extends HostsState {}
class RemoveLinkState extends HostsState {}
class ClearLinksState extends HostsState {}

//! Host Selection States
class HostSelectionChangedState extends HostsState {}
class HostSelectionClearedState extends HostsState {}

//! Show All Hosts States
class ShowAllHostsLoadingState extends HostsState {}
class ShowAllHostsSuccessState extends HostsState {}
class ShowAllHostsErrorState extends HostsState {
  final String errorMessage;
  ShowAllHostsErrorState({required this.errorMessage});
}

//! Show Instructor Profile States
class ShowInstructorProfileLoadingState extends HostsState {}
class ShowInstructorProfileSuccessState extends HostsState {}
class ShowInstructorProfileErrorState extends HostsState {
  final String errorMessage;
  ShowInstructorProfileErrorState({required this.errorMessage});
}

//! Add Instructor New Hosts States
class AddInstructorNewHostsLoadingState extends HostsState {}
class AddInstructorNewHostsSuccessState extends HostsState {}
class AddInstructorNewHostsErrorState extends HostsState {
  final String errorMessage;
  AddInstructorNewHostsErrorState({required this.errorMessage});
}
class GetPendingLinksSuccessState extends HostsState {}

class GetPendingLinksLoadingState extends HostsState {}

class GetPendingLinksLoadingMoreState extends HostsState {}

class GetPendingLinksLoadingMoreErrorState extends HostsState {
  final String errorMessage;

  GetPendingLinksLoadingMoreErrorState({required this.errorMessage});
}

class GetPendingLinksErrorState extends HostsState {
  final String errorMessage;

  GetPendingLinksErrorState(this.errorMessage);
}