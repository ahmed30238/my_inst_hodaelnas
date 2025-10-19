import 'dart:developer';

import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/chat_model/check_chat_tojson.dart';
import 'package:eazifly/data/models/general_models/session_item_model.dart';
import 'package:eazifly/data/models/home/change_session_status/change_session_status_tojson.dart';
import 'package:eazifly/domain/entities/change_session_status_entity.dart';
import 'package:eazifly/domain/entities/check_chat_entity.dart';
import 'package:eazifly/domain/entities/get_meeting_url_entity.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:eazifly/domain/entities/update_fcm_token_entity.dart';
import 'package:eazifly/domain/use_cases/change_session_status_to_ended.dart';
import 'package:eazifly/domain/use_cases/change_session_status_to_missed.dart';
import 'package:eazifly/domain/use_cases/change_session_status_to_started.dart';
import 'package:eazifly/domain/use_cases/change_session_status_usecase.dart';
import 'package:eazifly/domain/use_cases/check_chat_usecase.dart';
import 'package:eazifly/domain/use_cases/get_meeting_url_usecase.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_fcm_token_usecase.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/change_session_status_to_started_entity.dart';
import '../../../domain/entities/general_entities/taps_entities/session_list_entities.dart';

class HomePageCubit extends Cubit<HomePageState> {
  HomePageCubit({
    required this.getMySessionsUsecase,
    required this.getProgramQuestionUsecase,
    required this.updateFcmTokenUsecase,
    required this.checkChatUsecase,
    required this.changeSessionStatusToMissedUseCase,
    required this.changeSessionStatusToStartedUseCase,
    required this.changeSessionStatusToEndedUseCase,
    required this.getMeetingUrlUseCase,
  }) : super(HomePageInitial());

  static HomePageCubit get(context) => BlocProvider.of(context);

  GetMySessionsUseCase getMySessionsUsecase;
  GeneralSessionsListEntity? model;

  int currentPage = 1;
  final int perPage = 10;
  List<GeneralSessionItemModel> allSessions = [];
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
    formatDateToYearMonthDay(date);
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

        final updatedEntity = GeneralSessionsListEntity(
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

  // bool changeSessionStatusLoader = false;
  // ChangeSessionStatusEntity? changeSessionStatusEntity;
  // ChangeSessionStatusUsecase changeSessionStatusUsecase;

  // Future<void> changeSessionStatus({
  //   required int sessionId,
  //   required String status,
  // }) async {
  //   changeSessionStatusLoader = true;
  //   emit(ChangeSessionStatusLoadingState());
  //
  //   final result = await changeSessionStatusUsecase.call(
  //     parameter: ChangeSessionStatusParameters(
  //       data: ChangeSessionStatusToJson(sessionId: sessionId, status: status),
  //     ),
  //   );
  //
  //   result.fold(
  //     (failure) {
  //       changeSessionStatusLoader = false;
  //       emit(ChangeSessionStatusErrorState(failure.message));
  //     },
  //     (data) {
  //       changeSessionStatusLoader = false;
  //       changeSessionStatusEntity = data;
  //
  //       emit(ChangeSessionStatusSuccessState());
  //     },
  //   );
  // }

  bool changeSessionStatusToEndedLoader = false;
  ChangeSessionStatusEntity? changeSessionStatusToEndedEntity;
  ChangeSessionStatusToEndedUseCase changeSessionStatusToEndedUseCase;

  Future<void> changeSessionStatusToEnded({required int sessionId}) async {
    changeSessionStatusToEndedLoader = true;
    emit(ChangeSessionStatusToEndedLoadingState());

    final result = await changeSessionStatusToEndedUseCase.call(
      parameter: ChangeSessionStatusParameters(
        data: ChangeSessionStatusToJson(sessionId: sessionId),
      ),
    );

    result.fold(
      (failure) {
        changeSessionStatusToEndedLoader = false;
        emit(ChangeSessionStatusToEndedErrorState(failure.message));
      },
      (data) {
        changeSessionStatusToEndedLoader = false;
        changeSessionStatusToEndedEntity = data;

        emit(ChangeSessionStatusToEndedSuccessState());
      },
    );
  }

  bool changeSessionStatusToMissedLoader = false;
  ChangeSessionStatusEntity? changeSessionStatusToMissedEntity;
  ChangeSessionStatusToMissedUseCase changeSessionStatusToMissedUseCase;

  Future<void> changeSessionStatusToMissed({required int sessionId}) async {
    changeSessionStatusToMissedLoader = true;
    emit(ChangeSessionStatusToMissedLoadingState());

    final result = await changeSessionStatusToMissedUseCase.call(
      parameter: ChangeSessionStatusParameters(
        data: ChangeSessionStatusToJson(sessionId: sessionId),
      ),
    );

    result.fold(
      (failure) {
        changeSessionStatusToMissedLoader = false;
        emit(ChangeSessionStatusToMissedErrorState(failure.message));
      },
      (data) {
        changeSessionStatusToMissedLoader = false;
        changeSessionStatusToMissedEntity = data;

        emit(ChangeSessionStatusToMissedSuccessState());
      },
    );
  }

  bool changeSessionStatusToStartedLoader = false;
  ChangeSessionStatusToStartedEntity? changeSessionStatusToStartedEntity;
  ChangeSessionStatusToStartedUseCase changeSessionStatusToStartedUseCase;

  Future<void> changeSessionStatusToStarted({required int sessionId}) async {
    changeSessionStatusToStartedLoader = true;
    emit(ChangeSessionStatusToStartedLoadingState());

    final result = await changeSessionStatusToStartedUseCase.call(
      parameter: ChangeSessionStatusParameters(
        data: ChangeSessionStatusToJson(sessionId: sessionId),
      ),
    );

    result.fold(
      (failure) {
        changeSessionStatusToStartedLoader = false;
        emit(ChangeSessionStatusToStartedErrorState(failure.message));
      },
      (data) {
        changeSessionStatusToStartedLoader = false;
        changeSessionStatusToStartedEntity = data;
        emit(ChangeSessionStatusToStartedSuccessState());
      },
    );
  }

  bool getMeetingUrlLoader = false;
  GetMeetingUrlEntity? getMeetingUrlEntity;
  GetMeetingUrlUseCase getMeetingUrlUseCase;

  Future<void> getMeetingUrl({
    required int sessionId,
    required BuildContext context,
  }) async {
    getMeetingUrlLoader = true;
    emit(GetMeetingUrlLoadingState());

    final result = await getMeetingUrlUseCase.call(
      parameter: GetMeetingUrlParameters(sessionId: sessionId),
    );

    result.fold(
      (failure) {
        getMeetingUrlLoader = false;
        delightfulToast(message: failure.message, context: context);
        emit(GetMeetingUrlErrorState(failure.message));
      },
      (data) {
        getMeetingUrlLoader = false;
        getMeetingUrlEntity = data;
        emit(GetMeetingUrlSuccessState());
      },
    );
  }
}
