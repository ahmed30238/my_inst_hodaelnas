import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_chat.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_test_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/sudent_delivey_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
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

  var tabs = [
    "المواعيد",
    "الإحصائيات",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "الرسائل",
  ];
  List<Widget> screens = [
    const TimeTable(),
    StatsArea(
      chartData: chartData,
      gradientColors: gradientColors,
    ),
    const StudentTest(),
    const StudentDeliveries(),
    const Text("Reports"),
    const Chat(),
  ];
}
