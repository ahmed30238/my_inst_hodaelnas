import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/domain/use_cases/get_programs.dart';
import 'package:eazifly/presentation/controller/programs/programs_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgramsCubit extends Cubit<ProgramsState> {
  ProgramsCubit({
    required this.getProgramsUseCase,

  }) : super(ProgramsInitial());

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
        getProgramEntities = r;
        emit(GetProgramsSuccessState());
      },
    );
  }


}
