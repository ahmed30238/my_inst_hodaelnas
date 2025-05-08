import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/domain/entities/get_program_quizzes_using_program_id_entities.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/domain/entities/get_sessions_using_program_id_entities.dart';
import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_programs.dart';
import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
import 'package:eazifly/presentation/controller/programs/programs_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgramsCubit extends Cubit<ProgramsState> {
  ProgramsCubit(
      {required this.getProgramsUseCase,
      required this.getSessionsUsingProgramIdUsecase,
      required this.getProgramQuizzesUsingProgramIdUsecase})
      : super(ProgramsInitial());
  static ProgramsCubit get(context) => BlocProvider.of(context);
  final TextEditingController searchController = TextEditingController();
  GetProgramEntities? getProgramEntities;
  GetProgramsUseCase getProgramsUseCase;
  bool getProgramsLoader = false;
  void getPrograms({
    required bool isFilter,
    String? title,
  }) async {
    getProgramsLoader = true;
    emit(GetProgramsLoadingState());
    var res = await getProgramsUseCase.call(
        parameter: GetProgramsParameters(
      isFilter: isFilter,
      title: title,
    ));
    res.fold(
      (l) {
        getProgramsLoader = false;
        emit(GetProgramsErrorState(errorMessage: l.message));
      },
      (r) {
        getProgramsLoader = false;
        // r.data[0].
        getProgramEntities = r;
        emit(GetProgramsSuccessState());
      },
    );
  }

  GetSessionsUsingProgramIdEntities? getSessionsUsingProgramIdEntities;
  GetSessionsUsingProgramIdUsecase getSessionsUsingProgramIdUsecase;
  Future<void> getSessionsUsingProgramId({required int index}) async {
    emit(GetSessionUsingProgramIdLoadingState());
    var res = await getSessionsUsingProgramIdUsecase.call(
        parameter: GetSessionsUsingProgramIdParameters(
            programId: getProgramEntities?.data?[index].id ?? -1));
    res.fold(
      (l) {
        emit(GetSessionUsingProgramIdErrorState(errorMessage: l.message));
      },
      (r) {
        getSessionsUsingProgramIdEntities = r;
        emit(GetSessionUsingProgramIdSuccessState());
      },
    );
  }

  GetProgramQuizzesUsingProgramIdEntities?
      getProgramQuizzesUsingProgramIdEntities;
  GetProgramQuizzesUsingProgramIdUsecase getProgramQuizzesUsingProgramIdUsecase;
  Future<void> getQuizzesUsingProgramId({required int index}) async {
    emit(GetProgramQuizzesUsingProgramIdLoadingState());
    var res = await getProgramQuizzesUsingProgramIdUsecase.call(
        parameter: GetProgramQuizzesUsingProgramIdParameters(
            programId: getProgramEntities?.data?[index].id ?? -1));
    res.fold(
      (l) {
        emit(
            GetProgramQuizzesUsingProgramIdErrorState(errorMessage: l.message));
      },
      (r) {
        getProgramQuizzesUsingProgramIdEntities = r;
        emit(GetProgramQuizzesUsingProgramIdSuccessState());
      },
    );
  }

  bool isLoading = false;
  fetchData({required BuildContext context, required int index}) async {
    isLoading = true;
    emit(FetchingDataState());
    await Future.wait([
      getSessionsUsingProgramId(index: index),
      getQuizzesUsingProgramId(index: index),
    ]);
    isLoading = false;
    emit(FetchingDataState());
    Navigator.pushNamed(
      arguments: getProgramEntities?.data?[index].id ?? -1,
      context,
      RoutePaths.programDetails,
    );
  }
}
