// import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_chat.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_test_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/sudent_delivey_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudentsCubit extends Cubit<StudentsState> {
  StudentsCubit() : super(StudentsInitial());
  static StudentsCubit get(context) => BlocProvider.of(context);
  late TabController controller;

  void initController(TickerProvider vsync) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(InitControllerState());
            //todo do something
          }
        },
      );
  }


  List<Widget> screens = [
    StatsArea(
      chartData: chartData,
      gradientColors: gradientColors,
    ),
    const TimeTable(),
    const StudentTest(),
    const StudentDeliveries(),
    const Text("Reports"),
    const Chat(),
  ];

  var tabs = [
    "الإحصائيات",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "الرسائل",
  ];
}
