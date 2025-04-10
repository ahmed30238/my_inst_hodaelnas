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
