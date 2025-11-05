import 'dart:developer';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/routes/router.dart';
import 'package:eazifly/data/models/balance/post_withdraw_request_to_json.dart';
import 'package:eazifly/data/models/payment_methods/assign_payment_method_tojson.dart';
import 'package:eazifly/domain/entities/assign_favourite_payment_method_entity.dart';
import 'package:eazifly/domain/entities/assign_payment_method_entities.dart';
import 'package:eazifly/domain/entities/delete_assigned_payment_method_entity.dart';
import 'package:eazifly/domain/entities/get_assigned_payment_methods_entity.dart';
import 'package:eazifly/domain/entities/get_available_payment_method_entities.dart';
import 'package:eazifly/domain/entities/get_my_requests_entities.dart';
import 'package:eazifly/domain/entities/post_withdraw_request_entities.dart';
import 'package:eazifly/domain/use_cases/assign_favourite_payment_method_usecase.dart';
import 'package:eazifly/domain/use_cases/assign_payment_method_usecase.dart';
import 'package:eazifly/domain/use_cases/delete_assigned_payment_method_usecase.dart';
import 'package:eazifly/domain/use_cases/get_assigned_payment_method_usecase.dart';
import 'package:eazifly/domain/use_cases/get_available_payment_method_usecase.dart';
import 'package:eazifly/domain/use_cases/get_my_requests_usecase.dart';
import 'package:eazifly/domain/use_cases/post_withdraw_request_usecase.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinancialTransactionsCubit extends Cubit<FinancialTransactionsState> {
  FinancialTransactionsCubit({
    required this.getMyRequestsUsecase,
    required this.postWithdrawRequestUsecase,
    required this.getAvailablePaymentMethodUsecase,
    required this.assignPaymentMethodUsecase,
    required this.getAssignedPaymentMethodUsecase,
    required this.assignFavouritePaymentMethodUsecase,
    required this.deleteAssignedPaymentMethodUsecase,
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
      postWithdrawLoader = true;
      emit(WithdrawRequestLoadingState());
      final result = await postWithdrawRequestUsecase.call(
        parameter: PostWithdrawRequestParameters(
          data: PostWithdrawRequestToJson(
            amount: withdrawAmountController.text,
            instructorId: loginData?.id ?? -1,
            note: noteController.text,
            instructorPaymentMethodId: selectedPaymentMethodIdToWithdraw,
          ),
        ),
      );
      result.fold(
        (l) {
          postWithdrawLoader = false;
          emit(WithdrawRequestErrorState(errorMessage: l.message));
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

  bool isPassword = false;

  void changeIsPassword() {
    isPassword = !isPassword;
    emit(ChangeIsPasswordState());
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
        emit(GetMyRequestsErrorState(errorMessage: l.message));
      },
      (r) {
        getRequestsLoader = false;
        getMyRequestsEntities = r;
        emit(GetMyRequestsSuccessState());
      },
    );
  }

  GetAvailablePaymentMethodsEntity? getAvailablePaymentMethodsEntity;
  GetAvailablePaymentMethodUsecase getAvailablePaymentMethodUsecase;
  bool getAvailablePaymentMethodLoader = false;

  void getAvailablePaymentMethod() async {
    getAvailablePaymentMethodLoader = true;
    emit(GetAvailablePaymentMethodLoadingState()); // تصحيح الـ State
    final result = await getAvailablePaymentMethodUsecase.call(
      parameter: NoParameter(),
    );
    result.fold(
      (l) {
        getAvailablePaymentMethodLoader = false;
        emit(
          GetAvailablePaymentMethodErrorState(
            errorMessage: l.message,
          ), // تصحيح الـ State
        );
      },
      (r) {
        getAvailablePaymentMethodLoader = false;
        getAvailablePaymentMethodsEntity = r;
        emit(GetAvailablePaymentMethodSuccessState()); // تصحيح الـ State
      },
    );
  }

  GetAssignedPaymentMethodsEntity? getAssignedPaymentMethodEntities;
  GetAssignedPaymentMethodUsecase getAssignedPaymentMethodUsecase;
  bool getAssignedPaymentMethodLoader = false;

  void getAssignedPaymentMethods() async {
    getAssignedPaymentMethodLoader = true;
    emit(GetAssignedPaymentMethodsLoadingState());

    final result = await getAssignedPaymentMethodUsecase.call(
      parameter: NoParameter(),
    );

    result.fold(
      (l) {
        getAssignedPaymentMethodLoader = false;
        emit(GetAssignedPaymentMethodsErrorState(errorMessage: l.message));
      },
      (r) {
        getAssignedPaymentMethodLoader = false;
        getAssignedPaymentMethodEntities = r;
        emit(GetAssignedPaymentMethodsSuccessState());
      },
    );
  }

  AssignPaymentMethodEntities? assignInstructorPaymentEntities;
  AssignPaymentMethodUsecase assignPaymentMethodUsecase;
  bool assignPaymentMethodLoader = false;

  int chosenPaymentMethodIndex = -1;

  void changeChosenPaymentMethodIndex(int val) {
    chosenPaymentMethodIndex = val;
    fillAddNewCardFields();
    navKey.currentState?.pop();

    Future.delayed(const Duration(milliseconds: 100), () {
      navKey.currentState?.pushNamed(
        RoutePaths.addNewCardPath,
        arguments: {"cubit": this},
      );
    });

    emit(ChangeChosenPaymentMethodIndexState());
  }

  List<TextEditingController> addNewCardFields = [];

  void fillAddNewCardFields() {
    for (var controller in addNewCardFields) {
      controller.dispose();
    }
    addNewCardFields = List.generate(
      getAvailablePaymentMethodsEntity
              ?.data?[chosenPaymentMethodIndex]
              .paymentMethodsInformation
              ?.columns
              ?.length ??
          0,
      (index) => TextEditingController(),
    );
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> assignInstructorPayment(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    assignPaymentMethodLoader = true;
    emit(AssignPaymentMethodLoadingState());

    final result = await assignPaymentMethodUsecase.call(
      parameter: AssignPaymentMethodParameters(
        data: AssignPaymentMethodTojson(
          accountInformation: AssignPaymentMethodAccountInformationTojson(
            key:
                getAvailablePaymentMethodsEntity
                    ?.data?[chosenPaymentMethodIndex]
                    .paymentMethodsInformation
                    ?.columns
                    ?.first ??
                "",
            name: addNewCardFields.isNotEmpty
                ? addNewCardFields.first.text
                : "",
            password: addNewCardFields.length > 1
                ? addNewCardFields[1].text
                : "",
            cardNumber: addNewCardFields.length > 2
                ? addNewCardFields[2].text
                : "",
          ),
          instructorPaymentMethodId:
              getAvailablePaymentMethodsEntity
                  ?.data?[chosenPaymentMethodIndex]
                  .id ??
              0,
        ),
      ),
    );

    result.fold(
      (l) {
        assignPaymentMethodLoader = false;
        emit(AssignPaymentMethodErrorState(errorMessage: l.message));
        delightfulToast(
          message: l.message,
          context: context,
        ); // إضافة toast للخطأ
      },
      (r) {
        assignPaymentMethodLoader = false;
        assignInstructorPaymentEntities = r;
        emit(AssignPaymentMethodSuccessState()); // تصحيح الـ State
        delightfulToast(
          context: context,
          message: r.message ?? "تم إضافة وسيلة الدفع بنجاح",
        );
        clearAddNewCardFields();
        Navigator.pop(context);
        getAssignedPaymentMethods();
      },
    );
  }

  AssignFavouritePaymentMethodUsecase assignFavouritePaymentMethodUsecase;
  DeleteAssignedPaymentMethodUsecase deleteAssignedPaymentMethodUsecase;

  AssignFavouritePaymentMethodEntity? assignFavouritePaymentMethodEntity;
  bool assignFavouritePaymentMethodLoader = false;

  Future<void> assignFavouritePaymentMethod(
    int paymentMethodId,
    BuildContext context,
  ) async {
    assignFavouritePaymentMethodLoader = true;
    emit(AssignFavouritePaymentMethodLoadingState());

    final result = await assignFavouritePaymentMethodUsecase.call(
      parameter: AssignFavouritePaymentMethodParameter(
        paymentMethodId: paymentMethodId,
      ),
    );

    result.fold(
      (l) {
        assignFavouritePaymentMethodLoader = false;
        emit(AssignFavouritePaymentMethodErrorState(errorMessage: l.message));
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        assignFavouritePaymentMethodLoader = false;
        assignFavouritePaymentMethodEntity = r;
        emit(AssignFavouritePaymentMethodSuccessState());
        delightfulToast(
          context: context,
          message: r.message ?? "تم تعيين وسيلة الدفع المفضلة بنجاح",
        );
        getAssignedPaymentMethods(); // تحديث القائمة
      },
    );
  }

  DeleteAssignedPaymentMethodEntity? deleteAssignedPaymentMethodEntity;
  bool deleteAssignedPaymentMethodLoader = false;

  Future<void> deleteAssigedPaymentMethod(
    int paymentMethodId,
    BuildContext context,
  ) async {
    deleteAssignedPaymentMethodLoader = true;
    emit(DeleteAssignedPaymentMethodLoadingState());

    final result = await deleteAssignedPaymentMethodUsecase.call(
      parameter: DeleteAssignedPaymentMethodParameter(
        paymentMethodId: paymentMethodId,
      ),
    );

    result.fold(
      (l) {
        deleteAssignedPaymentMethodLoader = false;
        emit(DeleteAssignedPaymentMethodErrorState(errorMessage: l.message));
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        deleteAssignedPaymentMethodLoader = false;
        deleteAssignedPaymentMethodEntity = r;
        emit(DeleteAssignedPaymentMethodSuccessState());
        delightfulToast(
          context: context,
          message: r.message ?? "تم حذف وسيلة الدفع بنجاح",
        );
        getAssignedPaymentMethods();
      },
    );
  }

  void clearAddNewCardFields() {
    for (var controller in addNewCardFields) {
      controller.clear();
    }
  }

  @override
  Future<void> close() {
    noteController.dispose();
    withdrawAmountController.dispose();
    for (var controller in addNewCardFields) {
      controller.dispose();
    }
    return super.close();
  }

  int selectedPaymentMethodIdToWithdraw = -1;

  TextEditingController selectedPaymentMethodController =
      TextEditingController();

  void fillSelectedPaymentMethodToWithdraw(int id, {required String title}) {
    selectedPaymentMethodIdToWithdraw = id;
    selectedPaymentMethodController.text = title;
    emit(FilledSelectedPaymentMethodController());
    log("$selectedPaymentMethodIdToWithdraw");
  }
}
