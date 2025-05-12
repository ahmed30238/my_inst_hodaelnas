abstract class FinancialTransactionsState {}

class FinancialTransactionsInitial extends FinancialTransactionsState {}
class GetMyRequestsSuccessState extends FinancialTransactionsState {}
class GetMyRequestsLoadingState extends FinancialTransactionsState {}
class GetMyRequestsErrorState extends FinancialTransactionsState {
  final String errorMessage;

  GetMyRequestsErrorState({required this.errorMessage});
}
