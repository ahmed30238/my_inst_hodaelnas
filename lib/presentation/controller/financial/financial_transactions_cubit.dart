import 'dart:convert';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/balance/post_withdraw_request_to_json.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/data/models/payment_methods/assign_payment_method_tojson.dart';
import 'package:eazifly/domain/entities/assign_payment_method_entities.dart';
import 'package:eazifly/domain/entities/get_instructor_payment_method_entities.dart';
import 'package:eazifly/domain/entities/get_my_requests_entities.dart';
import 'package:eazifly/domain/entities/post_withdraw_request_entities.dart';
import 'package:eazifly/domain/use_cases/assign_payment_method_usecase.dart';
import 'package:eazifly/domain/use_cases/get_instructor_payment_method_usecase.dart';
import 'package:eazifly/domain/use_cases/get_my_requests_usecase.dart';
import 'package:eazifly/domain/use_cases/post_withdraw_request_usecase.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class FinancialTransactionsCubit extends Cubit<FinancialTransactionsState> {
  FinancialTransactionsCubit({
    required this.getMyRequestsUsecase,
    required this.postWithdrawRequestUsecase,
    required this.getInstructorPaymentMethodUsecase,
    required this.assignPaymentMethodUsecase,
  }) : super(FinancialTransactionsInitial());
  static FinancialTransactionsCubit get(context) => BlocProvider.of(context);
  TextEditingController withdrawAmountController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  GlobalKey<FormState> withdrawFormKey = GlobalKey<FormState>();
  PostWithdrawRequestEntities? postWithdrawRequestEntities;
  PostWithdrawRequestUsecase postWithdrawRequestUsecase;

  bool postWithdrawLoader = false;
  void postWithdrawRequest(BuildContext context) async {
    if (withdrawFormKey.currentState!.validate()) {
      var loginData = LoginDataModel.fromJson(
        jsonDecode(
          GetStorage().read(StorageEnum.loginModel.name),
        ),
      );
      postWithdrawLoader = true;
      emit(WithdrawRequestLoadingState());
      final result = await postWithdrawRequestUsecase.call(
        parameter: PostWithdrawRequestParameters(
          data: PostWithdrawRequestToJson(
            amount: withdrawAmountController.text,
            instructorId: loginData.id ?? -1,
            note: noteController.text,
            instructorPaymentMethodId: 2,
          ),
        ),
      );
      result.fold(
        (l) {
          postWithdrawLoader = false;
          emit(
            WithdrawRequestErrorState(errorMessage: l.message),
          );
          delightfulToast(message: l.message, context: context);
        },
        (r) {
          postWithdrawLoader = false;
          postWithdrawRequestEntities = r;
          clearControllers();
          delightfulToast(context: context, message: r.message ?? "");
          emit(WithdrawRequestSuccessState());
        },
      );
    }
  }

  clearControllers() {
    withdrawAmountController.clear();
    noteController.clear();
  }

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

  GetInstructorPaymentMethodEntities? getInstructorPaymentMethodEntities;
  GetInstructorPaymentMethodUsecase getInstructorPaymentMethodUsecase;
  bool getpaymentMethodLoader = false;
  void getInstructorPaymentMethod() async {
    getpaymentMethodLoader = true;
    emit(GetMyRequestsLoadingState());
    final result =
        await getInstructorPaymentMethodUsecase.call(parameter: NoParameter());
    result.fold(
      (l) {
        getpaymentMethodLoader = false;
        emit(
          GetMyRequestsErrorState(errorMessage: l.message),
        );
      },
      (r) {
        getpaymentMethodLoader = false;
        getInstructorPaymentMethodEntities = r;
        emit(GetMyRequestsSuccessState());
      },
    );
  }

  AssignPaymentMethodEntities? assignInstructorPaymentEntities;
  AssignPaymentMethodUsecase assignPaymentMethodUsecase;
  bool assignPaymentMethodLoader = false;
  void assignInstructorPayment({required int index}) async {
    assignPaymentMethodLoader = true;
    emit(AssignPaymentMethodLoadingState());
    assignPaymentMethodUsecase.call(
      parameter: AssignPaymentMethodParameters(
        data: AssignPaymentMethodTojson(
          accountInformation: AssignPaymentMethodAccountInformationTojson(
            name: "name",
            password: "password",
            cardNumber: "cardNumber",
          ),
          instructorPaymentMethodId:
              getInstructorPaymentMethodEntities?.data?[index].id ?? 0,
        ),
      ),
    );
  }

  @override
  Future<void> close() {
    noteController.dispose();
    withdrawAmountController.dispose();
    return super.close();
  }
}
