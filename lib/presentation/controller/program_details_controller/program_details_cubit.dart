import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_program_details_entities.dart';
import 'package:eazifly/domain/entities/get_program_quizzes_using_program_id_entities.dart';
import 'package:eazifly/domain/entities/get_program_users_entities.dart';
import 'package:eazifly/domain/use_cases/get_program_details_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_users_usecase.dart';
import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_test_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgramDetailsCubit extends Cubit<ProgramDetailsState> {
  ProgramDetailsCubit({
    required this.getProgramDetailsUsecase,
    required this.getSessionsUsingProgramIdUsecase,
    required this.getProgramUsersUsecase,
    required this.getProgramQuizzesUsingProgramIdUsecase,
  }) : super(CoureseInitial());

  static ProgramDetailsCubit get(context) => BlocProvider.of(context);
  late TabController controller;

  void initController(TickerProvider ticker, int programId) {
    controller = TabController(length: 3, vsync: ticker)
      ..addListener(() {
        if (controller.indexIsChanging) {
          emit(ChangeTabparState());
        }
        if (controller.index == 1) {
          getQuizzesUsingProgramId(programId: programId);
        }
      });
  }

  void disposeController() {
    controller.dispose();
  }

  List<String> tabs(BuildContext context) {
    final lang = context.loc!;
    return [
      lang.schedule, // المواعيد
      lang.exams, // الإمتحانات
      lang.statistics,
    ];
  }

  GetMySessionsEntity? getSessionsUsingProgramIdEntities;
  GetSessionsUsingProgramIdUsecase getSessionsUsingProgramIdUsecase;
  bool getSessionsUsingProgramIdLoader = false;

  Future<void> getSessionsUsingProgramId({
    required int programId,
    required BuildContext context,
  }) async {
    getSessionsUsingProgramIdLoader = true;
    emit(GetSessionUsingProgramIdLoadingState());
    var res = await getSessionsUsingProgramIdUsecase.call(
      parameter: GetSessionsUsingProgramIdParameters(programId: programId),
    );
    res.fold(
      (l) {
        getSessionsUsingProgramIdLoader = false;
        emit(GetSessionUsingProgramIdErrorState(errorMessage: l.message));
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        getSessionsUsingProgramIdLoader = false;
        getSessionsUsingProgramIdEntities = r;
        emit(GetSessionUsingProgramIdSuccessState());
      },
    );
  }

  GetProgramQuizzesUsingProgramIdEntities?
  getProgramQuizzesUsingProgramIdEntities;
  GetProgramQuizzesUsingProgramIdUsecase getProgramQuizzesUsingProgramIdUsecase;
  bool getProgramQuizzesUsingProgramIdLoader = false;

  Future<void> getQuizzesUsingProgramId({required int programId}) async {
    getProgramQuizzesUsingProgramIdLoader = true;
    emit(GetProgramQuizzesUsingProgramIdLoadingState());
    var res = await getProgramQuizzesUsingProgramIdUsecase.call(
      parameter: GetProgramQuizzesUsingProgramIdParameters(
        programId: programId,
      ),
    );
    res.fold(
      (l) {
        getProgramQuizzesUsingProgramIdLoader = false;
        emit(
          GetProgramQuizzesUsingProgramIdErrorState(errorMessage: l.message),
        );
      },
      (r) {
        getProgramQuizzesUsingProgramIdLoader = false;
        getProgramQuizzesUsingProgramIdEntities = r;
        emit(GetProgramQuizzesUsingProgramIdSuccessState());
      },
    );
  }

  // bool isLoading = false;
  // Future<void> fetchData(
  //     {required BuildContext context, required int programId}) async {
  //   isLoading = true;
  //   emit(FetchingDataState());
  //   await Future.wait([
  //     getSessionsUsingProgramId(programId: programId),
  //     getQuizzesUsingProgramId(programId: programId),
  //   ]);
  //   isLoading = false;
  //   emit(FetchingDataState());
  // }

  List<Widget> screens(BuildContext context) {
    List<Widget> screens = [
      TimeTable(
        // cubit: this,
        model: getSessionsUsingProgramIdEntities!,
      ),
      StudentTest(model: getProgramQuizzesUsingProgramIdEntities),
      StatsArea(chartData: chartData, gradientColors: gradientColors),
    ];
    return screens;
  }

  GetProgramDetailsEntity? getProgramDetailsEntities;
  GetProgramDetailsUsecase getProgramDetailsUsecase;
  bool getProgramDetailsLoader = false;

  void getProgramDetails({required int programId,required BuildContext context}) async {
    // getProgramQuizzesUsingProgramIdEntities.data.first.
    getProgramDetailsLoader = true;
    emit(FetProgramDetailsLoadingState());
    final res = await getProgramDetailsUsecase.call(
      parameter: GetProgramDetailsParameters(programId: programId),
    );
    res.fold(
      (l) {
        getProgramDetailsLoader = false;
        emit(GetProgramDetailsErrorState(errorMessage: l.message));
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        getProgramDetailsEntities = r;
        getProgramDetailsLoader = false;
        emit(GetProgramDetailsSuccessState());
      },
    );
  }

  GetProgramUsersEntities? getProgramUsersEntities;
  GetProgramUsersUsecase getProgramUsersUsecase;
  bool getProgramUsersLoader = false;

  void getProgramUsers({required int programId}) async {
    getProgramUsersLoader = true;
    emit(GetProgramUsersLoadingState());
    final res = await getProgramUsersUsecase.call(
      parameter: GetProgramUsersParameters(programId: programId),
    );
    res.fold(
      (l) {
        getProgramUsersLoader = false;
        emit(GetProgramUsersErrorState(errorMessage: l.message));
      },
      (r) {
        getProgramUsersLoader = false;
        getProgramUsersEntities = r;
        emit(GetProgramUsersSuccessState());
      },
    );
  }

  @override
  Future<void> close() {
    disposeController();
    return super.close();
  }
}
