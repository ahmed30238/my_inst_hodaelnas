import 'dart:developer';

import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/domain/entities/get_program_details_entities.dart';
import 'package:eazifly/domain/use_cases/get_program_details_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_test_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/general_entities/taps_entities/quiz_entities.dart';
import '../../../domain/entities/general_entities/taps_entities/session_list_entities.dart';

class ProgramDetailsCubit extends Cubit<ProgramDetailsState> {
  ProgramDetailsCubit({
    required this.getProgramDetailsUsecase,
    required this.getSessionsUsingProgramIdUseCase,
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
    _programSessionsScrollController.dispose();
  }

  List<String> tabs(BuildContext context) {
    final lang = context.loc!;
    return [lang.schedule, lang.exams, lang.statistics];
  }

  int currentPage = 1;
  final int perPage = 10;
  bool hasMoreData = true;
  bool isLoadingMore = false;
  GeneralSessionsListEntity? getSessionsUsingProgramIdEntities;
  GetSessionsUsingProgramIdUsecase getSessionsUsingProgramIdUseCase;
  bool getSessionsUsingProgramIdLoader = false;

  Future<void> getSessionsUsingProgramId({
    required int programId,
    required BuildContext context,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      emit(GetSessionUsingProgramIdLoadingState());
      currentPage = 1;
      getSessionsUsingProgramIdEntities = null;
      hasMoreData = true;
      getSessionsUsingProgramIdLoader = true;
    } else {
      if (isLoadingMore || !hasMoreData) return;
      isLoadingMore = true;
      emit(GetSessionsLoadMoreState());
    }

    var res = await getSessionsUsingProgramIdUseCase.call(
      parameter: GetSessionsUsingProgramIdParameters(
        programId: programId,
        currentPage: currentPage,
        perPage: perPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMore = false;
        if (isLoadMore) {
          emit(GetProgramSessionsLoadMoreErrorState(errorMessage: l.message));
        } else {
          emit(GetSessionUsingProgramIdErrorState(errorMessage: l.message));
          getSessionsUsingProgramIdLoader = false;
        }
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        isLoadingMore = false;

        if (isLoadMore && getSessionsUsingProgramIdEntities != null) {
          if (r.data != null) {
            getSessionsUsingProgramIdEntities!.data!.addAll(r.data!);
          }
          if (r.meta != null) {
            getSessionsUsingProgramIdEntities!.meta = r.meta;
          }
        } else {
          getSessionsUsingProgramIdEntities = r;
        }

        if (r.meta != null) {
          hasMoreData = currentPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreData = (r.data?.length ?? 0) >= perPage;
        }

        currentPage++;

        log("length is ${getSessionsUsingProgramIdEntities?.data?.length}");

        getSessionsUsingProgramIdLoader = false;
        emit(GetSessionUsingProgramIdSuccessState());
      },
    );
  }

  void loadMoreSessions({
    required int programId,
    required BuildContext context,
  }) {
    if (hasMoreData && !isLoadingMore) {
      getSessionsUsingProgramId(
        programId: programId,
        context: context,
        isLoadMore: true,
      );
    }
  }

  final ScrollController _programSessionsScrollController = ScrollController();

  ScrollController get programSessionsScrollController =>
      _programSessionsScrollController;

  List<Widget> screens(BuildContext context) {
    List<Widget> screens = [
      TimeTable(
        model: getSessionsUsingProgramIdEntities,
        scrollController: programSessionsScrollController,
        isLoadingMore: isLoadingMore,
      ),
      StudentTest(model: getProgramQuizzesUsingProgramIdEntities),
      StatsArea(chartData: chartData, gradientColors: gradientColors),
    ];
    return screens;
  }

  GeneralQuizzesListEntity? getProgramQuizzesUsingProgramIdEntities;
  GetProgramQuizzesUsingProgramIdUsecase getProgramQuizzesUsingProgramIdUsecase;
  bool getProgramQuizzesUsingProgramIdLoader = false;

  Future<void> getQuizzesUsingProgramId({required int programId}) async {
    getProgramQuizzesUsingProgramIdLoader = true;
    emit(GetProgramQuizzesUsingProgramIdLoadingState());
    var res = await getProgramQuizzesUsingProgramIdUsecase.call(
      parameter: GetProgramQuizzesUsingProgramIdParameters(
        programId: programId,
        perPage: 10,
        currentPage: 1,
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

  GetProgramDetailsEntity? getProgramDetailsEntities;
  GetProgramDetailsUsecase getProgramDetailsUsecase;
  bool getProgramDetailsLoader = false;

  void getProgramDetails({
    required int programId,
    required BuildContext context,
  }) async {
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

  // GetProgramUsersEntities? getProgramUsersEntities;
  // GetProgramUsersUseCase getProgramUsersUseCase;
  // bool getProgramUsersLoader = false;
  //
  // void getProgramUsers({required int programId}) async {
  //   getProgramUsersLoader = true;
  //   emit(GetProgramUsersLoadingState());
  //   final res = await getProgramUsersUseCase.call(
  //     parameter: GetProgramUsersParameters(
  //       programId: programId,
  //       currentPage: 1,
  //       perPage: 10,
  //     ),
  //   );
  //   res.fold(
  //     (l) {
  //       getProgramUsersLoader = false;
  //       emit(GetProgramUsersErrorState(errorMessage: l.message));
  //     },
  //     (r) {
  //       getProgramUsersLoader = false;
  //       getProgramUsersEntities = r;
  //       emit(GetProgramUsersSuccessState());
  //     },
  //   );
  // }

  @override
  Future<void> close() {
    disposeController();
    return super.close();
  }
}
