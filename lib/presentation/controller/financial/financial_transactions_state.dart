abstract class FinancialTransactionsState {}

class FinancialTransactionsInitial extends FinancialTransactionsState {}

class GetMyRequestsSuccessState extends FinancialTransactionsState {}

class GetMyRequestsLoadingState extends FinancialTransactionsState {}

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
