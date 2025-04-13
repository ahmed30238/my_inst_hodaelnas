import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/domain/entities/get_sessions_using_program_id_entities.dart';
import 'package:eazifly/domain/use_cases/get_programs.dart';
import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
import 'package:eazifly/presentation/controller/programs/programs_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgramsCubit extends Cubit<ProgramsState> {
  ProgramsCubit({
    required this.getProgramsUseCase,
    required this.getSessionsUsingProgramIdUsecase,
  }) : super(ProgramsInitial());
  static ProgramsCubit get(context) => BlocProvider.of(context);

  GetProgramEntities? getProgramEntities;
  GetProgramsUseCase getProgramsUseCase;
  void getPrograms() async {
    emit(GetProgramsLoadingState());
    var res = await getProgramsUseCase.call(parameter: NoParameter());
    res.fold(
      (l) {
        emit(GetProgramsErrorState(errorMessage: l.message));
      },
      (r) {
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
}
