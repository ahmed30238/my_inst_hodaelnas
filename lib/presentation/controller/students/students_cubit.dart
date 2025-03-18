// import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/deliveries_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/report_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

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
    TimeTable(
      separatorPadding: 8.h,
    ),
    const ExamBodyWidget(),
    const DeliveriesBodyWidget(),
    const ReportBody(),
    const NotesBodyWidget(),
  ];
  late SlidableController slidablecontroller;
  void initslidablecontroller(TickerProvider vsync) {
    slidablecontroller = SlidableController(vsync);
  }

  Future<void> openSlidable() async {
    await slidablecontroller.openTo(.2);
  }

  Future<void> closeSlidable() async {
    await slidablecontroller.close();
  }

  var tabs = [
    "الإحصائيات",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];
  bool isNextLect = false;

  void changeNextLect() {
    isNextLect = !isNextLect;
    emit(ChangeNextLectState());
  }

  @override
  Future<void> close() {
    controller.dispose();
    slidablecontroller.dispose();
    return super.close();
  }
}
