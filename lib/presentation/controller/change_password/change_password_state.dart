abstract class ChangePasswordState {}

class ChangePasswordInitial extends ChangePasswordState {}

class ChangePasswordLoadingState extends ChangePasswordState {}

class ChangePasswordSuccessState extends ChangePasswordState {}

class ChangeCurrentVisibilityState extends ChangePasswordState {}

class ChangePasswordErrorState extends ChangePasswordState {
  final String errorMessage;

  ChangePasswordErrorState({required this.errorMessage});
}
