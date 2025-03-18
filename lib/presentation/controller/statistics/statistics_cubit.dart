import 'package:eazifly/presentation/controller/statistics/statistics_state.dart';
import 'package:eazifly/presentation/view/statistics/widgets/lecture_stats_pie_chart_body.dart';
import 'package:eazifly/presentation/view/statistics/widgets/meetings_chart_body.dart';
import 'package:eazifly/presentation/view/statistics/widgets/profits_chart_body.dart';
import 'package:eazifly/presentation/view/statistics/widgets/student_stats_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  StatisticsCubit() : super(StatisticsInitial());
  static StatisticsCubit get(context) => BlocProvider.of(context);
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
    const LectureStatsBody(),
    const StudentStatsBody(),
    const ProfitsChartBody(),
    const MeetingsChartBody(),
    // const DeliveriesBodyWidget(),
  ];
  var tabs = [
    "المحاضرات",
    "الطلاب",
    "الأرباح",
    "اللقاءات",
  ];
}
