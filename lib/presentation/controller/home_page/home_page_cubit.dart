import 'dart:developer';

import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/chat_model/check_chat_tojson.dart';
import 'package:eazifly/data/models/home/change_session_status/change_session_status_tojson.dart';
import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/domain/entities/change_session_status_entity.dart';
import 'package:eazifly/domain/entities/check_chat_entity.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:eazifly/domain/entities/update_fcm_token_entity.dart';
import 'package:eazifly/domain/use_cases/change_session_status_usecase.dart';
import 'package:eazifly/domain/use_cases/check_chat_usecase.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_fcm_token_usecase.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageCubit extends Cubit<HomePageState> {
  HomePageCubit({
    required this.getMySessionsUsecase,
    required this.getProgramQuestionUsecase,
    required this.updateFcmTokenUsecase,
    required this.checkChatUsecase,
    required this.changeSessionStatusUsecase,
  }) : super(HomePageInitial());

  static HomePageCubit get(context) => BlocProvider.of(context);

  GetMySessionsUsecase getMySessionsUsecase;
  GetMySessionsEntity? model;

  int currentPage = 1;
  final int perPage = 10;
  List<GetMySessionsSessionsDatumModel> allSessions = [];
  bool hasMoreData = true;
  bool isLoadingMore = false;

  void getSessions({bool isLoadMore = false}) async {
    if (!isLoadMore) {
      emit(GetSessionsLoadingState());
      currentPage = 1;
      allSessions.clear();
      hasMoreData = true;
    } else {
      if (isLoadingMore || !hasMoreData) return;
      isLoadingMore = true;
      emit(GetSessionsLoadMoreState());
    }
    var date = DateTime.now();
    formatDate(date);
    var res = await getMySessionsUsecase.call(
      parameter: GetMySessionsParameters(
        currentPage: currentPage,
        perPage: perPage,
        date: date.toString().substring(0, 11),
      ),
    );

    res.fold(
      (l) {
        isLoadingMore = false;
        if (isLoadMore) {
          emit(GetSessionsLoadMoreErrorState(errorMessage: l.message));
        } else {
          emit(GetSessionsErrorState(errorMessage: l.message));
        }
      },
      (r) {
        model = r;
        isLoadingMore = false;

        if (r.data != null) {
          if (isLoadMore) {
            allSessions.addAll(r.data!);
          } else {
            allSessions = List.from(r.data!);
          }
        }

        if (r.meta != null) {
          hasMoreData = currentPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreData = (r.data?.length ?? 0) >= perPage;
        }

        currentPage++;

        final updatedEntity = GetMySessionsEntity(
          data: allSessions,
          meta: r.meta,
        );
        log("length is ${allSessions.length}");
        emit(GetSessionsSuccessState(getMySessionsEntities: updatedEntity));
      },
    );
  }

  void loadMoreSessions() {
    if (hasMoreData && !isLoadingMore) {
      getSessions(isLoadMore: true);
    }
  }

  CheckChatUsecase checkChatUsecase;
  CheckChatEntity? checkChatEntity;
  bool checkChatLoader = false;

  Future<void> checkChat({required String receiverId}) async {
    checkChatLoader = true;
    emit(CheckChatLoadingState());

    final result = await checkChatUsecase.call(
      parameter: CheckChatParameters(
        data: CheckChatTojson(
          senderType: "Instructor",
          senderId: loginData?.id.toString() ?? "",
          receiverId: receiverId,
          receiverType: "User",
        ),
      ),
    );

    result.fold(
      (l) {
        checkChatLoader = false;
        emit(CheckChatErrorState(errorMessage: l.message));
      },
      (r) {
        checkChatLoader = false;
        checkChatEntity = r;
        emit(CheckChatSuccessState());
      },
    );
  }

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

  Future<void> updateFcmToken({
    required String fcmToken,
    required BuildContext context,
  }) async {
    emit(UpdateFcmTokenLoadingState());

    final res = await updateFcmTokenUsecase.call(
      parameter: UpdateFcmTokenParameter(fcmToken: fcmToken),
    );

    res.fold(
      (l) {
        emit(UpdateFcmTokenErrorState(errorMessage: l.message));
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        updateFcmTokenEntity = r;
        emit(UpdateFcmTokenSuccessState());
      },
    );
  }

  void refreshSessions() {
    getSessions(isLoadMore: false);
  }

  bool changeSessionStatusLoader = false;
  ChangeSessionStatusEntity? changeSessionStatusEntity;
  ChangeSessionStatusUsecase changeSessionStatusUsecase;

  Future<void> changeSessionStatus({
    required int sessionId,
    required String status,
  }) async {
    changeSessionStatusLoader = true;
    emit(ChangeSessionStatusLoadingState());

    final result = await changeSessionStatusUsecase.call(
      parameter: ChangeSessionStatusParameters(
        data: ChangeSessionStatusToJson(sessionId: sessionId, status: status),
      ),
    );

    result.fold(
      (failure) {
        changeSessionStatusLoader = false;
        emit(ChangeSessionStatusErrorState(failure.message));
      },
      (data) {
        changeSessionStatusLoader = false;
        changeSessionStatusEntity = data;

        emit(ChangeSessionStatusSuccessState());
      },
    );
  }
}
