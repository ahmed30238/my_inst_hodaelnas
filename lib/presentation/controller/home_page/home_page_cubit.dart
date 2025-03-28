import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/change_question_status_entities.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:eazifly/domain/entities/get_questions_entities.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/entities/update_question_entities.dart';
import 'package:eazifly/domain/use_cases/change_question_status_usecase.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_question_usecase.dart';
import 'package:eazifly/domain/use_cases/get_question_usecase.dart';
import 'package:eazifly/domain/use_cases/post_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_question_usecase.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageCubit extends Cubit<HomePageState> {
  HomePageCubit({
    required this.getMySessionsUsecase,
    // required this.getQuestionsUsecase,
    // required this.postQuestionUsecase,
    // required this.changeQuestionStatusUsecase,
    required this.getProgramQuestionUsecase,
    // required this.updateQuestionUsecase,
  }) : super(HomePageInitial());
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

  // GetQuestionUsecase getQuestionsUsecase;
  // GetQuestionsEntities? getQuestionsEntities;
  // void getQuestions({required int programId}) async {
  //   emit(PostQuestionsLoadingState());
  //   var res = await getQuestionsUsecase.call(
  //     parameter: GetQuestionsParameters(
  //       programId: programId,
  //     ),
  //   );
  //   res.fold(
  //     (l) {
  //       emit(PostQuestionsErrorState(errorMessage: l.message));
  //     },
  //     (r) {
  //       getQuestionsEntities = r;
  //       emit(PostQuestionsSuccessState());
  //     },
  //   );
  // }

  // ChangeQuestionStatusUsecase changeQuestionStatusUsecase;
  // ChangeQuestionStatusEntities? changeQuestionStatusEntities;
  // void changeQuestionStatus() async {
  //   emit(PostQuestionsLoadingState());
  //   var res = await changeQuestionStatusUsecase.call(
  //     parameter: ChangeQuestionStatusParameters(
  //       status: "approved",
  //       questionId: 4,
  //     ),
  //   );
  //   res.fold(
  //     (l) {
  //       emit(PostQuestionsErrorState(errorMessage: l.message));
  //     },
  //     (r) {
  //       changeQuestionStatusEntities = r;
  //       emit(PostQuestionsSuccessState());
  //     },
  //   );
  // }



  GetProgramQuestionUsecase getProgramQuestionUsecase;
  GetProgramQuestionEntities? getProgramQuestionEntities;
  void getProgramQuestion() async {
    emit(GetProgramQuestionsLoadingState());
    var res = await getProgramQuestionUsecase.call(
      parameter: GetProgramQuestionParameters(
        programId: 1,
      ),
    );
    res.fold(
      (l) {
        emit(GetProgramQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        getProgramQuestionEntities = r;
        emit(GetProgramQuestionsSuccessState());
      },
    );
  }
}
