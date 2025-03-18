import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/presentation/controller/courses/courese_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_test_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoureseCubit extends Cubit<CoureseState> {
  CoureseCubit() : super(CoureseInitial());
  static CoureseCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  void initController(TickerProvider ticker) {
    controller = TabController(length: 3, vsync: ticker)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(ChangeTabparState());
            // do something
          }
        },
      );
  }

  var tabs = [
    "المواعيد",
    "الإمتحانات",
    "الإحصائيات",
  ];
  List<Widget> screens = [
    const TimeTable(),
    const StudentTest(),
    StatsArea(
      chartData: chartData,
      gradientColors: gradientColors,
    ),
  ];
}
