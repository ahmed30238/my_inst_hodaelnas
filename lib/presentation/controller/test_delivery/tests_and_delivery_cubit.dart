import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/tests.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TestsAndDeliveryCubit extends Cubit<TestsAndDeliveryState> {
  TestsAndDeliveryCubit() : super(TestsAndDeliveryInitial());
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

  List<Widget> body = [
    const TestScreen(),
    const DeliveryScreen(),
  ];
}
