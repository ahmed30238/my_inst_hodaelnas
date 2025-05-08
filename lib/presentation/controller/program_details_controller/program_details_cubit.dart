import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/domain/entities/get_program_details_entities.dart';
import 'package:eazifly/domain/use_cases/get_program_details_usecase.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_test_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgramDetailsCubit extends Cubit<ProgramDetailsState> {
  ProgramDetailsCubit({required this.getProgramDetailsUsecase})
      : super(CoureseInitial());
  static ProgramDetailsCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  void initController(TickerProvider ticker) {
    controller = TabController(length: 3, vsync: ticker)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(ChangeTabparState());
          }
        },
      );
  }

  void disposeController() {
    controller.dispose();
  }

  var tabs = [
    "المواعيد",
    "الإمتحانات",
    "الإحصائيات",
  ];
  List<Widget> screens(BuildContext context) {
    List<Widget> screens = [
      TimeTable(
        model: ProgramsCubit.get(context).getSessionsUsingProgramIdEntities,
      ),
      StudentTest(
        model: ProgramsCubit.get(context).getProgramQuizzesUsingProgramIdEntities
      ),
      StatsArea(
        chartData: chartData,
        gradientColors: gradientColors,
      ),
    ];
    return screens;
  }

  GetProgramDetailsEntities? getProgramDetailsEntities;
  GetProgramDetailsUsecase getProgramDetailsUsecase;
  bool getProgramDetailsLoader = false;
  void getProgramDetails({required int programId}) async {
    getProgramDetailsLoader = true;
    emit(FetProgramDetailsLoadingState());
    final res = await getProgramDetailsUsecase.call(
      parameter: GetProgramDetailsParameters(programId: programId),
    );
    res.fold(
      (l) {
        getProgramDetailsLoader = false;
        emit(GetProgramDetailsErrorState(errorMessage: l.message));
      },
      (r) {
        getProgramDetailsEntities = r;
        getProgramDetailsLoader = false;
        emit(GetProgramDetailsSuccessState());
      },
    );
  }

  @override
  Future<void> close() {
    disposeController();
    return super.close();
  }
}
