abstract class FinancialTransactionsState {}

class FinancialTransactionsInitial extends FinancialTransactionsState {}

class ChangeIsPasswordState extends FinancialTransactionsState {}

class ChangeChosenPaymentMethodIndexState extends FinancialTransactionsState {}

class GetMyRequestsSuccessState extends FinancialTransactionsState {}

class GetMyRequestsLoadingState extends FinancialTransactionsState {}

class FilledSelectedPaymentMethodController
    extends FinancialTransactionsState {}

class GetMyRequestsErrorState extends FinancialTransactionsState {
  final String errorMessage;

  GetMyRequestsErrorState({required this.errorMessage});
}

class WithdrawRequestSuccessState extends FinancialTransactionsState {}

class WithdrawRequestLoadingState extends FinancialTransactionsState {}

class WithdrawRequestErrorState extends FinancialTransactionsState {
  final String errorMessage;

  WithdrawRequestErrorState({required this.errorMessage});
}

class AssignPaymentMethodLoadingState extends FinancialTransactionsState {}

class AssignPaymentMethodSuccessState extends FinancialTransactionsState {}

class AssignPaymentMethodErrorState extends FinancialTransactionsState {
  final String errorMessage;

  AssignPaymentMethodErrorState({required this.errorMessage});
}

class GetAssignedPaymentMethodsLoadingState
    extends FinancialTransactionsState {}

class GetAssignedPaymentMethodsSuccessState
    extends FinancialTransactionsState {}

class GetAssignedPaymentMethodsErrorState extends FinancialTransactionsState {
  final String errorMessage;

  GetAssignedPaymentMethodsErrorState({required this.errorMessage});
}

class GetAvailablePaymentMethodLoadingState
    extends FinancialTransactionsState {}

class GetAvailablePaymentMethodSuccessState
    extends FinancialTransactionsState {}

class GetAvailablePaymentMethodErrorState extends FinancialTransactionsState {
  final String errorMessage;

  GetAvailablePaymentMethodErrorState({required this.errorMessage});
}

class AssignFavouritePaymentMethodLoadingState
    extends FinancialTransactionsState {}

class AssignFavouritePaymentMethodSuccessState
    extends FinancialTransactionsState {}

class AssignFavouritePaymentMethodErrorState
    extends FinancialTransactionsState {
  final String errorMessage;

  AssignFavouritePaymentMethodErrorState({required this.errorMessage});
}

class DeleteAssignedPaymentMethodLoadingState
    extends FinancialTransactionsState {}

class DeleteAssignedPaymentMethodSuccessState
    extends FinancialTransactionsState {}

class DeleteAssignedPaymentMethodErrorState extends FinancialTransactionsState {
  final String errorMessage;

  DeleteAssignedPaymentMethodErrorState({required this.errorMessage});
}
