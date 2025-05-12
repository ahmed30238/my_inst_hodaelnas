import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/domain/entities/get_my_requests_entities.dart';
import 'package:eazifly/domain/use_cases/get_my_requests_usecase.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinancialTransactionsCubit extends Cubit<FinancialTransactionsState> {
  FinancialTransactionsCubit({
    required this.getMyRequestsUsecase,
  }) : super(FinancialTransactionsInitial());
  static FinancialTransactionsCubit get(context) => BlocProvider.of(context);

  GetMyRequestsEntities? getMyRequestsEntities;
  GetMyRequestsUsecase getMyRequestsUsecase;
  bool getRequestsLoader = false;
  void getMyRequests() async {
    getRequestsLoader = true;
    emit(GetMyRequestsLoadingState());
    final result = await getMyRequestsUsecase.call(parameter: NoParameter());
    result.fold(
      (l) {
        getRequestsLoader = false;
        emit(
          GetMyRequestsErrorState(errorMessage: l.message),
        );
      },
      (r) {
        getRequestsLoader = false;
        getMyRequestsEntities = r;
        emit(GetMyRequestsSuccessState());
      },
    );
  }
}
