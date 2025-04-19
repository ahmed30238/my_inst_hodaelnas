import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_question_usecase.dart';
import 'package:eazifly/domain/use_cases/post_cancel_session_entities.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageCubit extends Cubit<HomePageState> {
  HomePageCubit({
    required this.getMySessionsUsecase,
    required this.getProgramQuestionUsecase,
    required this.postCancelSessionUsecase,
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
//! not used
  // GetQuestionUsecase getQuestionsUsecase;
  // GetQuestionsEntities? getQuestionsEntities;
  // void getQuestions({required int questionId}) async {
  //   // emit(PostQuestionsLoadingState());
  //   var res = await getQuestionsUsecase.call(
  //     parameter: GetQuestionsParameters(
  //       questionId: questionId,
  //     ),
  //   );
  //   res.fold(
  //     (l) {
  //       // emit(PostQuestionsErrorState(errorMessage: l.message));
  //     },
  //     (r) {
  //       getQuestionsEntities = r;
  //       // emit(PostQuestionsSuccessState());
  //     },
  //   );
  // }
//! not used dashboard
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
//! not used 
  // GetCancelSessionReasonUsecase getCancelSessionReasonUsecase;
  // GetCancelSessionReasonEntities? getCancelSessionReasonEntities;
  // getCancelSessionReason() async {
  //   emit(GetProgramQuestionsLoadingState());
  //   var res =
  //       await getCancelSessionReasonUsecase.call(parameter: NoParameter());
  //   res.fold(
  //     (l) {
  //       emit(GetProgramQuestionsErrorState(errorMessage: l.message));
  //     },
  //     (r) {
  //       getCancelSessionReasonEntities = r;
  //       emit(GetProgramQuestionsSuccessState());
  //     },
  //   );
  // }
//! not used
  PostCancelSessionEntities? postCancelSessionEntities;
  PostCancelSessionUsecase postCancelSessionUsecase;
  postCancelSession() async {
    PostCancelSessionToJson data = PostCancelSessionToJson(
      instructorId: 2,
      meetingSessionId: 1,
      reasonId: 1,
    );
    emit(GetProgramQuestionsLoadingState());
    var res = await postCancelSessionUsecase.call(
        parameter: PostCancelSessionParameters(data: data));
    res.fold(
      (l) {
        log("cancel session error");
        emit(GetProgramQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        postCancelSessionEntities = r;
        log("cancel session success");
        emit(GetProgramQuestionsSuccessState());
      },
    );
  }

//! not used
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
