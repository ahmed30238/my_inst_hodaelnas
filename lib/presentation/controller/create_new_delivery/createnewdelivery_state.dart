abstract class CreatenewdeliveryState {}

class CreatenewdeliveryInitial extends CreatenewdeliveryState {}

class DecrementStepperInexState extends CreatenewdeliveryState {}

class ChangeStepperInexState extends CreatenewdeliveryState {}

class IncrementStepperInexState extends CreatenewdeliveryState {}

class CheckBoxValState extends CreatenewdeliveryState {}

class ChangeIsAllCheckedState extends CreatenewdeliveryState {}

class PostSessionAssignmentErrorState extends CreatenewdeliveryState {
  final String errorMessage;

  PostSessionAssignmentErrorState({required this.errorMessage});
}

class PostSessionAssignmentSuccessState extends CreatenewdeliveryState {}

class PostSessionAssignmentLoadingState extends CreatenewdeliveryState {}

class UpdateSessionAssignmentErrorState extends CreatenewdeliveryState {
  final String errorMessage;

  UpdateSessionAssignmentErrorState({required this.errorMessage});
}

class UpdateSessionAssignmentSuccessState extends CreatenewdeliveryState {}

class UpdateSessionAssignmentLoadingState extends CreatenewdeliveryState {}
