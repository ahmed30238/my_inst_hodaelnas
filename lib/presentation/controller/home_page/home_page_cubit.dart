import 'package:eazifly/data/models/chat_model/check_chat_tojson.dart';
import 'package:eazifly/domain/entities/check_chat_entity.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:eazifly/domain/entities/update_fcm_token_entity.dart';
import 'package:eazifly/domain/use_cases/check_chat_usecase.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_fcm_token_usecase.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageCubit extends Cubit<HomePageState> {
  HomePageCubit({
    required this.getMySessionsUsecase,
    required this.getProgramQuestionUsecase,
    required this.updateFcmTokenUsecase,
    required this.checkChatUsecase,
    // required this.postCancelSessionUsecase,
  }) : super(HomePageInitial());

  static HomePageCubit get(context) => BlocProvider.of(context);

  GetMySessionsUsecase getMySessionsUsecase;
  GetMySessionsEntity? model;

  void getSessions() async {
    emit(GetSessionsLoadingState());

    var res =
        await getMySessionsUsecase.call(parameter: GetMySessionsParameters());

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

  CheckChatUsecase checkChatUsecase;
  CheckChatEntity? checkChatEntity;

  Future<void> checkChat() async {
     

    emit(CheckChatLoadingState());

    final result = await checkChatUsecase.call(
      parameter: CheckChatParameters(
        data: CheckChatTojson(
          senderType: "User",
          senderId: loginData?.id.toString() ?? "",
          receiverId:
              "2", //getHomeCurrentSessionEntity?.data?.instructor ?? "", // TODO actual instrucor id
          receiverType: "Instructor",
        ),
      ),
    );

    result.fold(
      (l) {
        emit(CheckChatErrorState(errorMessage: l.message));
      },
      (r) {
        checkChatEntity = r;
        emit(CheckChatSuccessState());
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
  GetProgramQuestionUsecase getProgramQuestionUsecase;
  GetProgramQuestionEntities? getProgramQuestionEntities;

  void getProgramQuestion() async {
    emit(GetProgramQuestionsLoadingState());

    var res = await getProgramQuestionUsecase.call(
      parameter: GetProgramQuestionParameters(programId: 1),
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

  UpdateFcmTokenEntity? updateFcmTokenEntity;
  UpdateFcmTokenUsecase updateFcmTokenUsecase;

  void updateFcmToken({required String fcmToken}) async {
    emit(UpdateFcmTokenLoadingState());

    final res = await updateFcmTokenUsecase.call(
      parameter: UpdateFcmTokenParameter(fcmToken: fcmToken),
    );

    res.fold(
      (l) {
        emit(UpdateFcmTokenErrorState(errorMessage: l.message));
      },
      (r) {
        updateFcmTokenEntity = r;
        emit(UpdateFcmTokenSuccessState());
      },
    );
  }
}
