import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_questions_entities.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/domain/use_cases/get_question_usecase.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageCubit extends Cubit<HomePageState> {
  HomePageCubit(
      {required this.getMySessionsUsecase, required this.getQuestionsUsecase})
      : super(HomePageInitial());
  static HomePageCubit get(context) => BlocProvider.of(context);

  GetMySessionsUsecase getMySessionsUsecase;
  GetMySessionsEntities? model;
  void getSessions() async {
    emit(GetSessionsLoadingState());
    var res = await getMySessionsUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        emit(GetSessionsErrorState(errorMessage: l.message));
      },
      (r) {
        model = r;
        emit(GetSessionsSuccessState(getMySessionsEntities: r));
      },
    );
  }

  GetQuestionUsecase getQuestionsUsecase;
  GetQuestionsEntities? getQuestionsEntities;
  void getQuestions({required int programId}) async {
    emit(GetQuestionsLoadingState());
    var res = await getQuestionsUsecase.call(
      parameter: GetQuestionsParameters(
        programId: programId,
      ),
    );
    res.fold(
      (l) {
        emit(GetQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        getQuestionsEntities = r;
        emit(GetQuestionsSuccessState());
      },
    );
  }
}
