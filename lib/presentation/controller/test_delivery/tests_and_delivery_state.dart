abstract class TestsAndDeliveryState {}

class TestsAndDeliveryInitial extends TestsAndDeliveryState {}

class ChangeTapBarIndexState extends TestsAndDeliveryState {}
class GetUserAssignmentLoadingState extends TestsAndDeliveryState {}
class GetUserAssignmentSuccessState extends TestsAndDeliveryState {}
class GetUserAssignmentErrorState extends TestsAndDeliveryState {
  final String errorMessage;

  GetUserAssignmentErrorState({required this.errorMessage});
}
