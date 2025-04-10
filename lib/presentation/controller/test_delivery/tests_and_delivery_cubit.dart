import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/domain/entities/get_user_assignment_entities.dart';
import 'package:eazifly/domain/use_cases/get_user_assignment_usecase.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/tests.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TestsAndDeliveryCubit extends Cubit<TestsAndDeliveryState> {
  TestsAndDeliveryCubit({required this.getUserAssignmentUsecase})
      : super(TestsAndDeliveryInitial());
  static TestsAndDeliveryCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  final tabs = [
    "الاختبارات",
    'التسليمات',
  ];
  int tapbarIndex = 0;
  void changeTapbarIndex(index) {
    tapbarIndex = index;
    emit(ChangeTapBarIndexState());
  }

  GetUserAssignmentUsecase getUserAssignmentUsecase;
  GetUserAssignmentEntities? getUserAssignmentEntities;
  bool getAssignmentsLoader = false;
  void getUserAssignemt() async {
    getAssignmentsLoader = true;
    emit(GetUserAssignmentLoadingState());
    var res = await getUserAssignmentUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        getAssignmentsLoader = false;
        emit(GetUserAssignmentErrorState(errorMessage: l.message));
      },
      (r) {
        getUserAssignmentEntities = r;
        getAssignmentsLoader = false;

        emit(GetUserAssignmentSuccessState());
      },
    );
  }

  /**

  void getSessions() async {
    emit(GetSessionsLoadingState());
    var res = await getMySessionsUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        emit(GetSessionsErrorState(errorMessage: l.message));
      },
      (r) {
        model = r;
        emit(GetSessionsSuccessState(getMySessionsEntities: r));
      },
    );
  }
   */

  List<Widget> body = [
    const TestScreen(),
    const DeliveryScreen(),
  ];
}
