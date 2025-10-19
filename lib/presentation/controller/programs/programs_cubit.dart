import 'package:eazifly/core/helper_methods/helper_methods.dart';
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
  GetProgramsEntity? getProgramEntities;
  GetProgramsUseCase getProgramsUseCase;
  bool getProgramsLoader = false;
  void getPrograms({
    required bool isFilter,
    String? title,
    required BuildContext context,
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
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        getProgramsLoader = false;
        getProgramEntities = r;
        emit(GetProgramsSuccessState());
      },
    );
  }


}
