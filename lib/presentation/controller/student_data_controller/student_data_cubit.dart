import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudentDataCubit extends Cubit<StudentDataState> {
  StudentDataCubit() : super(StudentDataInitial());
  static StudentDataCubit get(context) => BlocProvider.of(context);

  late TabController controller;

  void initController(TickerProvider vsync) {
    controller = TabController(
      length: tabs.length,
      vsync: vsync,
    )..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(InitControllerState());
            // changeTabsIndex(controller.index);
            //todo do something
          }
        },
      );
  }

  List<bool> checked = [];
  bool isAllChecked = false;

  void changeAllCheckedValue() {
    isAllChecked = !isAllChecked;
    emit(ChangeIsAllCheckedState());
  }

  changeCheckBoxVal(int btnNum) {
    checked[btnNum] = !checked[btnNum];
    emit(CheckBoxValState());
  }

  int tabsIndex = 0;
  void changeTabsIndex(int index) {
    tabsIndex = index;
    emit(ChangeTabsIndex());
  }
  var tabs = [
    "المواعيد",
    "الإحصائيات",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "الرسائل",
  ];
}
