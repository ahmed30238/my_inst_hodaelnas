import 'dart:developer';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/no_return_data_model/no_return_data_entity.dart';
import 'package:eazifly/data/models/details/get_session_details_model.dart';
import 'package:eazifly/data/models/sessions/add_meeting_session_content_to_json.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_games_entity.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_session_content_using_session_id_entity.dart';
import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/use_cases/add_meeting_session_content_after_session.dart';
import 'package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_assignmets_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_content_using_session_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_details_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_reports_usecase.dart';
import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_feedback_usecase.dart';
import 'package:eazifly/domain/use_cases/post_cancel_session_entities.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/get_student_assignment_entities.dart';
import '../../../domain/entities/get_user_quizzes_entities.dart';
import '../../../domain/entities/get_user_reports_entities.dart';

class LectureCubit extends Cubit<LectureState> {
  LectureCubit({
    required this.getCancelSessionReasonUsecase,
    required this.postCancelSessionUsecase,
    required this.getSessionReportsUsecase,
    required this.getSessionDetailsUseCase,
    required this.getSessionAssignmentUsecase,
    required this.getSessionsUsingProgramIdUseCase,
    required this.getProgramQuizzesUsingProgramIdUsecase,
    required this.getUserFeedbackUseCase,
    required this.getSessionContentUsingSessionIdUseCase,
    required this.addMeetingSessionContentAfterSessionUseCase,
    required this.getGamesUseCase,
  }) : super(LectureInitial());

  static LectureCubit get(context) => BlocProvider.of(context);
  TabController? controller;
  int userId = -1;

  void fillUserId(int val) {
    userId = val;
  }

  void initController({required TickerProvider vsync, required int sessionId}) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(() {
        if (controller!.indexIsChanging) {
          emit(TabIndexState());
        }
        int programId =
            int.tryParse(getSessionDetailsEntities?.data?.programId ?? "0") ??
            0;
        log("this is my program id $programId");
        switch (controller?.index) {
          case 0:
            getSessionContentUsingSessionId(sessionId: sessionId);
            break;
          case 1:
            getGames(programId: programId);
            break;
          case 2:
            getSessionsUsingProgramId(programId: programId);
            break;
          case 3:
            getQuizzesUsingProgramId(programId: programId);
            break;
          case 4:
            getSessionAssignments(sessionId: sessionId);
            break;
          case 5:
            getSessionReports(sessionId: sessionId);
            break;
          case 6:
            getUserFeedBack(
              getSessionDetailsEntities?.data?.users?[userIndex].id ?? 0,
            );
            break;
          default:
        }
      });
  }

  final ScrollController _gamesScrollController = ScrollController();

  ScrollController get gamesScrollController => _gamesScrollController;

  void initGamesScrollController({required int programId}) {
    _gamesScrollController.addListener(() {
      if (_gamesScrollController.position.pixels >=
          _gamesScrollController.position.maxScrollExtent * .9) {
        loadMoreGames(programId: programId);
      }
    });
  }

  GetGamesEntity? getGamesEntity;
  GetGamesUseCase getGamesUseCase;
  bool getGamesLoader = false;
  bool isLoadingMoreGames = false;
  bool hasMoreGames = false;
  int currentGamesPage = 1;
  static const perGamesPage = 10;

  Future<void> getGames({
    bool isLoadMore = false,
    required int programId,
  }) async {
    if (!isLoadMore) {
      currentGamesPage = 1;
      getGamesLoader = true;
      hasMoreGames = true;
      getGamesEntity = null;
      emit(GetGamesLoadingState());
    } else {
      if (isLoadingMoreGames || !hasMoreGames) return;
      isLoadingMoreGames = true;
      emit(GetGamesLoadingMoreState());
    }

    final res = await getGamesUseCase.call(
      parameter: GetGamesParameters(
        programId: programId,
        currentPage: currentGamesPage,
        perPage: perGamesPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMoreGames = false;
        if (isLoadMore) {
          emit(GetGamesLoadingMoreErrorState(errorMessage: l.message));
        } else {
          getGamesLoader = false;
          emit(GetGamesErrorState(errorMessage: l.message));
        }
      },
      (r) {
        isLoadingMoreGames = false;
        if (isLoadMore && getGamesEntity != null) {
          if (r.data != null) {
            getGamesEntity!.data!.addAll(r.data!);
          }
          if (r.meta != null) {
            getGamesEntity!.meta = r.meta;
          }
        } else {
          getGamesEntity = r;
        }

        if (r.meta != null) {
          hasMoreGames = currentGamesPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreGames = (r.data?.length ?? 0) >= perGamesPage;
        }

        currentGamesPage++;
        getGamesLoader = false;
        emit(GetGamesSuccessState());
      },
    );
  }

  void loadMoreGames({required int programId}) {
    if (hasMoreGames && !isLoadingMoreGames) {
      getGames(programId: programId, isLoadMore: true);
    }
  }

  bool getFeedbackLoader = false;
  final GetUserFeedbackUsecase getUserFeedbackUseCase;
  GetUserFeedbackEntities? getUserFeedbackEntities;

  Future<void> getUserFeedBack(int userId) async {
    getFeedbackLoader = true;
    emit(GetUserFeedbackLoadingState());
    final res = await getUserFeedbackUseCase.call(
      parameter: GetUserFeedbackParameters(userId: userId),
    );
    res.fold(
      (l) {
        getFeedbackLoader = false;
        emit(GetUserFeedbackErrorState(errorMessage: l.message));
      },
      (r) {
        getFeedbackLoader = false;
        getUserFeedbackEntities = r;
        // initIsReadList();
        emit(GetUserFeedbackSuccesState());
      },
    );
  }

  var tabs = [
    "محتوى المحاضرة",
    "الانشطة",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];
  GetMySessionsEntity? getSessionsUsingProgramIdEntities;
  GetSessionsUsingProgramIdUsecase getSessionsUsingProgramIdUseCase;
  bool getSessionsUsingProgramIdLoader = false;

  Future<void> getSessionsUsingProgramId({required int programId}) async {
    getSessionsUsingProgramIdLoader = true;
    emit(GetSessionUsingProgramIdLoadingState());
    var res = await getSessionsUsingProgramIdUseCase.call(
      parameter: GetSessionsUsingProgramIdParameters(
        programId: programId,
        currentPage: 1,
        perPage: 10,
      ),
    );
    res.fold(
      (l) {
        getSessionsUsingProgramIdLoader = false;
        emit(GetSessionUsingProgramIdErrorState(errorMessage: l.message));
      },
      (r) {
        getSessionsUsingProgramIdLoader = false;
        getSessionsUsingProgramIdEntities = r;
        emit(GetSessionUsingProgramIdSuccessState());
      },
    );
  }

  GetQuizzesTapsEntity? getProgramQuizzesUsingProgramIdEntities;
  GetProgramQuizzesUsingProgramIdUsecase getProgramQuizzesUsingProgramIdUsecase;
  bool getProgramQuizzesUsingProgramIdLoader = false;

  Future<void> getQuizzesUsingProgramId({required int programId}) async {
    getProgramQuizzesUsingProgramIdLoader = true;
    emit(GetProgramQuizzesUsingProgramIdLoadingState());
    var res = await getProgramQuizzesUsingProgramIdUsecase.call(
      parameter: GetProgramQuizzesUsingProgramIdParameters(
        programId: programId,
      ),
    );
    res.fold(
      (l) {
        getProgramQuizzesUsingProgramIdLoader = false;
        emit(
          GetProgramQuizzesUsingProgramIdErrorState(errorMessage: l.message),
        );
      },
      (r) {
        getProgramQuizzesUsingProgramIdLoader = false;
        getProgramQuizzesUsingProgramIdEntities = r;
        emit(GetProgramQuizzesUsingProgramIdSuccessState());
      },
    );
  }

  int cancelReasonIndex = -1;

  changeCancelReasonIndex(int index) {
    cancelReasonIndex = index;
    emit(CancelReasonIndexState());
  }

  //! api
  GetCancelSessionReasonUsecase getCancelSessionReasonUsecase;
  GetCancelSessionReasonEntities? getCancelSessionReasonEntities;
  bool getCancelSessionReasonLoader = false;

  Future<void> getCancelSessionReason() async {
    getCancelSessionReasonLoader = true;
    emit(GetProgramQuestionsLoadingState());
    var res = await getCancelSessionReasonUsecase.call(
      parameter: NoParameter(),
    );
    res.fold(
      (l) {
        getCancelSessionReasonLoader = false;
        emit(GetProgramQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        getCancelSessionReasonEntities = r;
        getCancelSessionReasonLoader = false;
        emit(GetProgramQuestionsSuccessState());
      },
    );
  }

  GetSessionDetailsEntities? getSessionDetailsEntities;
  GetSessionDetailsUsecase getSessionDetailsUseCase;
  bool getSessionDetailsLoading = false;
  List<GetSessionDetailsUserModel> usersList = [];
  int userIndex = 0;

  void onNextUserTapped() {
    if (userIndex < usersList.length - 1) {
      userIndex++;
      fillUserId(usersList[userIndex].id ?? -1);
      getSessionDetails(sessionId: 1); //TODO
      log("can increment");
    }
    log("can't increment");
    emit(IncrementUserIndexState());
  }

  void onPreviousUserTapped() {
    if (userIndex > 0) {
      userIndex--;
      fillUserId(usersList[userIndex].id ?? -1);
      log("can decrement");
    }
    log("can't decrement");
    emit(DecrementUserIndexState());
  }

  Future<void> getSessionDetails({required int sessionId}) async {
    usersList = [];
    log("started");
    getSessionDetailsLoading = true;
    emit(GetSessionDetailsLoadingState());
    var res = await getSessionDetailsUseCase.call(
      parameter: GetSessionDetailsParameters(sessionId),
    );
    res.fold(
      (l) {
        getSessionDetailsLoading = false;
        log("left");
        emit(GetSessionDetailsErrorState(errorMessage: l.message));
      },
      (r) {
        getSessionDetailsEntities = r;
        usersList.addAll(r.data?.users ?? []);
        log(
          "name is ${usersList.first.userName} length is ${usersList.length}",
        );
        log("right");
        getSessionDetailsLoading = false;
        emit(GetSessionDetailsSuccessState());
      },
    );
  }

  PostCancelSessionEntities? postCancelSessionEntities;
  PostCancelSessionUsecase postCancelSessionUsecase;
  bool postCancelSessionLoader = false;

  Future<void> postCancelSession(int sessionId, BuildContext context) async {
    if (getCancelSessionReasonEntities?.data?.isEmpty == true ||
        cancelReasonIndex == -1) {
      delightfulToast(
        message: "يجب اختيار سبب الغاء المحاضرة",
        context: context,
      );
      return;
    }
    postCancelSessionLoader = true;
    PostCancelSessionToJson data = PostCancelSessionToJson(
      instructorId: loginData?.id ?? -1,
      meetingSessionId: sessionId,
      reasonId:
          getCancelSessionReasonEntities?.data?[cancelReasonIndex].id ?? -1,
    );
    emit(GetProgramQuestionsLoadingState());
    var res = await postCancelSessionUsecase.call(
      parameter: PostCancelSessionParameters(data: data),
    );
    res.fold(
      (l) {
        log("cancel session error");
        cancelReasonIndex = -1;
        delightfulToast(message: l.message, context: context);
        postCancelSessionLoader = false;
        emit(GetProgramQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        postCancelSessionEntities = r;
        postCancelSessionLoader = false;
        cancelReasonIndex = -1;
        if (r.status == 422) {
          delightfulToast(message: r.message ?? "", context: context);
        } else {
          delightfulToast(message: "تم ارسال الطلب بنجاح", context: context);
        }
        emit(GetProgramQuestionsSuccessState());
      },
    );
  }

  GetAssignmentsTapsEntity? getSessionAssignmentsEntities;
  GetSessionAssignmetsUsecase getSessionAssignmentUsecase;
  bool getSessionAssignmentsLoader = false;

  Future<void> getSessionAssignments({required int sessionId}) async {
    getSessionAssignmentsLoader = true;
    emit(GetSessionAssignmentsLoadingState());
    var res = await getSessionAssignmentUsecase.call(
      parameter: GetSessionAssignmentsParameters(sessionId: sessionId),
    );
    res.fold(
      (l) {
        getSessionAssignmentsLoader = false;
        log("left");
        emit(GetSessionAssignmentsErrorState(errorMessage: l.message));
      },
      (r) {
        getSessionAssignmentsEntities = r;
        log("right");
        getSessionAssignmentsLoader = false;
        emit(GetSessionAssignmentsSuccessState());
      },
    );
  }

  GetReportsTapsEntity? getSessionReportsEntity;
  GetSessionReportsUsecase getSessionReportsUsecase;
  bool getSessionReportsLoader = false;

  Future<void> getSessionReports({required int sessionId}) async {
    getSessionReportsLoader = true;
    emit(GetSessionReportsLoadingState());
    var res = await getSessionReportsUsecase.call(
      parameter: GetSessionReportsParameters(sessionId: sessionId),
    );
    res.fold(
      (l) {
        getSessionReportsLoader = false;
        log("left");
        emit(GetSessionReportsErrorState(errorMessage: l.message));
      },
      (r) {
        getSessionReportsEntity = r;
        log("right");
        getSessionReportsLoader = false;
        emit(GetSessionReportsSuccessState());
      },
    );
  }

  List<bool> checkedContent = [];

  void fillCheckedContent() {
    final list = getSessionContentUsingSessionIdEntity?.data;
    checkedContent = list?.map((e) => e.checked ?? false).toList() ?? [];
    log("$checkedContent");
  }

  void changeContentCheckValue(int index) {
    if (checkedContent[index]) return;
    checkedContent[index] = true;
    emit(ChangeCheckedContentValueState());
    log("checked context");
  }

  GetSessionContentUsingSessionIdEntity? getSessionContentUsingSessionIdEntity;
  GetSessionContentUsingSessionIdUseCase getSessionContentUsingSessionIdUseCase;
  bool getSessionContentUsingSessionIdLoader = false;

  Future<void> getSessionContentUsingSessionId({required int sessionId}) async {
    getSessionContentUsingSessionIdLoader = true;
    emit(GetSessionContentUsingSessionIdLoadingState());
    var res = await getSessionContentUsingSessionIdUseCase.call(
      parameter: GetSessionContentUsingSessionIdParameters(
        sessionId: sessionId,
      ),
    );
    res.fold(
      (l) {
        getSessionContentUsingSessionIdLoader = false;
        log("left");
        emit(
          GetSessionContentUsingSessionIdErrorState(errorMessage: l.message),
        );
      },
      (r) {
        getSessionContentUsingSessionIdEntity = r;
        log("right");
        getSessionContentUsingSessionIdLoader = false;
        fillCheckedContent();
        emit(GetSessionContentUsingSessionIdSuccessState());
      },
    );
  }

  AddMeetingSessionContentAfterSessionUseCase
  addMeetingSessionContentAfterSessionUseCase;
  NoReturnDataEntity? noReturnDataEntity;
  bool addSessionContentAfterSessionLoader = false;

  Future<void> addSessionContentAfterSession({
    required String sessionId,
    required int index,
  }) async {
    addSessionContentAfterSessionLoader = true;
    emit(AddSessionContentAfterSessionLoadingState());
    changeContentCheckValue(index);
    var res = await addMeetingSessionContentAfterSessionUseCase.call(
      parameter: AddMeetingSessionContentAfterSessionParameters(
        data: AddMeetingSessionContentAfterSessionToJson(
          sessionId: sessionId,
          programSessionContentId:
              getSessionContentUsingSessionIdEntity?.data?[index].id
                  .toString() ??
              "",
        ),
      ),
    );
    res.fold(
      (l) {
        addSessionContentAfterSessionLoader = false;
        log("left");
        checkedContent[index] = false;
        emit(AddSessionContentAfterSessionErrorState(errorMessage: l.message));
      },
      (r) {
        noReturnDataEntity = r;
        log("right");
        addSessionContentAfterSessionLoader = false;
        emit(AddSessionContentAfterSessionSuccessState());
      },
    );
  }
}
