import 'dart:async';
import 'dart:developer';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/no_return_data_model/no_return_data_entity.dart';
import 'package:eazifly/data/models/activities_model/get_all_activity_folders_model.dart';
import 'package:eazifly/data/models/details/get_session_details_model.dart';
import 'package:eazifly/data/models/sessions/add_meeting_session_content_to_json.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/entities/activities/flashcards/get_all_flashcards_entity.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:eazifly/domain/entities/activities/get_folder_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/get_activity_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/search/search_activity_and_folders_entity.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_session_content_using_session_id_entity.dart';
import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/use_cases/activities/assign_user_to_activity.dart';
import 'package:eazifly/domain/use_cases/activities/flashcards/get_all_flashcads_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/get_all_activity_folders_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/get_folder_by_id_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/search/search_activity_and_folders_usecase.dart';
import 'package:eazifly/domain/use_cases/add_meeting_session_content_after_session.dart';
import 'package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_assignmets_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_content_using_session_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_details_usecase.dart';
import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_feedback_usecase.dart';
import 'package:eazifly/domain/use_cases/post_cancel_session_entities.dart';
import 'package:eazifly/presentation/controller/common/generic_pagination_mixin.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/view/lecture/activities/folders_view.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/activity_model_system/repo/base_activity_repo.dart';
import '../../../domain/entities/activities/show_activity_system/flash_card_entity.dart';
import '../../../domain/entities/activities/show_activity_system/media_entity.dart';
import '../../../domain/entities/activities/show_activity_system/word_wall_entity.dart';
import '../../../domain/entities/general_entities/taps_entities/assignments_entity.dart';
import '../../../domain/entities/general_entities/taps_entities/quiz_entities.dart';
import '../../../domain/entities/general_entities/taps_entities/session_list_entities.dart';
import '../../../domain/entities/show_report_questions_entity.dart';
import '../../../domain/use_cases/get_user_reports_usecase.dart';
import '../../../domain/use_cases/show_report_question_usecase.dart';
import '../../../domain/use_cases/get_games_usecase.dart';
import '../../view/lecture/lecture_report_details_view/inter_face.dart';

class LectureCubit extends Cubit<LectureState>
    with GenericPaginationMixin
    implements ReportQuestionsProvider {
  LectureCubit({
    required this.getCancelSessionReasonUsecase,
    required this.postCancelSessionUsecase,
    required this.getSessionDetailsUseCase,
    required this.getSessionAssignmentUsecase,
    required this.getSessionsUsingProgramIdUseCase,
    required this.getProgramQuizzesUsingProgramIdUsecase,
    required this.getUserFeedbackUseCase,
    required this.getSessionContentUsingSessionIdUseCase,
    required this.addMeetingSessionContentAfterSessionUseCase,
    required this.getAllActivityFoldersUseCase,
    required this.getFolderByIdUseCase,
    required this.assignUserToActivityUseCase,
    required this.getReportQuestionsUseCase,
    required this.searchActivityAndFoldersUseCase,
    required this.getAllFlashCardsUseCase,
    required this.activityRepository,
    required this.getUserReportsUseCase,
  }) : super(LectureInitial());
  final GetUserReportsUseCase getUserReportsUseCase;

  // ============================================
  // Folders UI State (Public API - used externally)
  // ============================================
  List<FileItem> currentItems = [];
  List<String> pathHistory = ['الأنشطة'];
  List<String> folderIdHistory = ['root'];

  // ============================================
  // Tab Controller
  // ============================================
  static LectureCubit get(context) => BlocProvider.of(context);
  TabController? controller;
  int userId = -1;
  int currentProgramId = -1;
  bool isSessionStarted = false;
  int? length;

  final TextEditingController searchInActivitiesController =
      TextEditingController();
  var tabs = [
    "محتوى المحاضرة",
    "الانشطة",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];
  var notStartedTabs = [
    "الانشطا",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];

  // ============================================
  // Session Details
  // ============================================
  GetSessionDetailsEntities? getSessionDetailsEntities;
  GetSessionDetailsUsecase getSessionDetailsUseCase;
  bool getSessionDetailsLoading = false;
  List<GetSessionDetailsUserModel> usersList = [];
  int userIndex = 0;
  PageController usersPageViewController = PageController();

  // ============================================
  // Session Content (Tab 0)
  // ============================================
  GetSessionContentUsingSessionIdEntity? getSessionContentUsingSessionIdEntity;
  GetSessionContentUsingSessionIdUseCase getSessionContentUsingSessionIdUseCase;
  bool getSessionContentUsingSessionIdLoader = false;
  List<bool> checkedContent = [];
  final ScrollController _sessionContentScrollController = ScrollController();
  ScrollController get sessionContentScrollController =>
      _sessionContentScrollController;
  bool isLoadingMoreSessionContent = false;
  bool hasMoreSessionContent = false;
  int currentSessionContentPage = 1;
  static const perSessionContentPage = 10;

  // ============================================
  // Activity Folders (Tab 1)
  // ============================================
  GetAllActivityFoldersEntity? activityFoldersEntity;
  final GetAllActivityFoldersUseCase getAllActivityFoldersUseCase;
  bool activityFoldersLoading = false;

  GetFolderByIdUsecase getFolderByIdUseCase;
  bool getFolderByIdLoader = false;
  GetFolderByIdEntity? getFolderByIdEntity;

  // Activity Repository (WordWall, FlashCards, Media)
  final IActivityRepository activityRepository;
  bool getWordWallByIdLoader = false;
  WordWallEntity? wordWallEntity;
  bool getMediaByIdLoader = false;
  MediaActivityEntity? mediaActivityEntity;
  bool getFlashCardByIdLoader = false;
  FlashCardEntity? flashCardEntity;

  // Assign User to Activity
  bool assignUserToActivityLoader = false;
  AssignUserToActivityUseCase assignUserToActivityUseCase;
  NoReturnDataEntity? assignUserToActivityEntity;

  // Search Activities & Folders
  bool searchActivityAndFoldersLoader = false;
  SearchActivityAndFoldersUseCase searchActivityAndFoldersUseCase;
  SearchActivityAndFoldersEntity? searchActivityAndFoldersEntity;

  // Get All Flash Cards
  bool getAllFlashCardsLoader = false;
  GetAllFlashCardsEntity? getAllFlashCardsEntity;
  GetAllFlashCardsUseCase getAllFlashCardsUseCase;

  // ============================================
  // Sessions / Timetable (Tab 2)
  // ============================================
  GeneralSessionsListEntity? getSessionsUsingProgramIdEntities;
  GetSessionsUsingProgramIdUsecase getSessionsUsingProgramIdUseCase;
  bool getSessionsUsingProgramIdLoader = false;
  final ScrollController _sessionsScrollController = ScrollController();
  ScrollController get sessionsScrollController => _sessionsScrollController;
  bool isInited = false;
  bool isLoadingMoreSessions = false;
  bool hasMoreSessions = false;
  int currentSessionsPage = 1;
  static const perSessionsPage = 10;

  // ============================================
  // Quizzes (Tab 3)
  // ============================================
  GeneralQuizzesListEntity? getProgramQuizzesUsingProgramIdEntities;
  GetProgramQuizzesUsingProgramIdUsecase getProgramQuizzesUsingProgramIdUsecase;
  bool getProgramQuizzesUsingProgramIdLoader = false;
  final ScrollController _quizzesScrollController = ScrollController();
  ScrollController get quizzesScrollController => _quizzesScrollController;
  bool isLoadingMoreQuizzes = false;
  bool hasMoreQuizzes = false;
  int currentQuizzesPage = 1;
  static const perQuizzesPage = 10;

  // ============================================
  // Assignments (Tab 4)
  // ============================================
  GeneralAssignmentsListEntity? getSessionAssignmentsEntities;
  GetSessionAssignmentsUseCase getSessionAssignmentUsecase;
  bool getSessionAssignmentsLoader = false;
  final ScrollController _assignmentsScrollController = ScrollController();
  ScrollController get assignmentsScrollController =>
      _assignmentsScrollController;
  bool isLoadingMoreAssignments = false;
  bool hasMoreAssignments = false;
  int currentAssignmentsPage = 1;
  static const perAssignmentsPage = 10;

  // ============================================
  // Reports (Tab 5)
  // ============================================
  late final reportsPagination = PaginationState<GeneralReportsEntity>(
    perPage: 10,
  );
  GeneralReportsEntity? get getUserReportsEntity => reportsPagination.data;
  bool get getReportsLoader => reportsPagination.isLoading;
  final ScrollController _reportsScrollController = ScrollController();
  ScrollController get reportsScrollController => _reportsScrollController;

  final ShowReportQuestionsUsecase getReportQuestionsUseCase;
  @override
  bool get getReportQuestionsLoader => _getReportQuestionsLoader;
  bool _getReportQuestionsLoader = false;
  @override
  ShowReportQuestionsEntity? reportQuestionsEntity;

  // ============================================
  // User Feedback (Tab 6)
  // ============================================
  GeneralFeedbacksListEntities? getUserFeedbackEntities;
  final GetUserFeedbackUsecase getUserFeedbackUseCase;
  bool getFeedbackLoader = false;
  final ScrollController _feedbackScrollController = ScrollController();
  ScrollController get feedbackScrollController => _feedbackScrollController;
  bool isLoadingMoreFeedback = false;
  bool hasMoreFeedback = false;
  int currentFeedbackPage = 1;
  static const perFeedbackPage = 10;

  // ============================================
  // Cancel Session
  // ============================================
  int cancelReasonIndex = -1;
  GetCancelSessionReasonUsecase getCancelSessionReasonUsecase;
  GetCancelSessionReasonEntities? getCancelSessionReasonEntities;
  bool getCancelSessionReasonLoader = false;
  PostCancelSessionEntities? postCancelSessionEntities;
  PostCancelSessionUsecase postCancelSessionUsecase;
  bool postCancelSessionLoader = false;

  // ============================================
  // Session Content (After Session)
  // ============================================
  AddMeetingSessionContentAfterSessionUseCase
      addMeetingSessionContentAfterSessionUseCase;
  NoReturnDataEntity? noReturnDataEntity;
  bool addSessionContentAfterSessionLoader = false;

  // ============================================
  // User ID Management
  // ============================================
  void fillUserId(int val) {
    userId = val;
  }

  fillCurrentProgramId(int id) {
    currentProgramId = id;
  }

  void updateUserIndex(int index) {
    userIndex = index;
  }

  void increase(int index) {
    index++;
    emit(IncrementUserIndexState());
  }

  // ============================================
  // Tab Controller Initialization
  // ============================================
  void initController({required TickerProvider vsync, required int sessionId}) {
    int programId = getSessionDetailsEntities?.data?.programId ?? 0;
    fillCurrentProgramId(programId);
    controller = TabController(length: length ?? 0, vsync: vsync)
      ..addListener(() {
        _onTabChanged(sessionId, programId);
      });
  }

  void _onTabChanged(int sessionId, int programId) {
    final currentIndex = controller?.index ?? 0;
    emit(TabIndexState(currentIndex: currentIndex));

    int programId = getSessionDetailsEntities?.data?.programId ?? 0;
    fillCurrentProgramId(programId);

    if (isSessionStarted) {
      _handleStartedSessionTabs(sessionId, programId);
    } else {
      _handleNotStartedSessionTabs(sessionId, programId);
    }
  }

  void ensureTabInitialized(int sessionId, int programId) {
    if (controller != null && !controller!.indexIsChanging) {
      _onTabChanged(sessionId, programId);
    }
  }

  void _handleStartedSessionTabs(int sessionId, int programId) {
    switch (controller?.index) {
      case 0:
        getSessionContentUsingSessionId(sessionId: sessionId);
        initSessionContentScrollController(sessionId: sessionId);
        break;
      case 1:
        getAllActivityFoldersInLecture();
        break;
      case 2:
        getSessionsUsingProgramId(programId: programId);
        initSessionsScrollController();
        break;
      case 3:
        getQuizzesUsingProgramId(programId: programId);
        initQuizzesScrollController();
        break;
      case 4:
        getSessionAssignments(sessionId: sessionId);
        initAssignmentsScrollController(sessionId: sessionId);
        break;
      case 5:
        getUserReports(userSubscriptionId: _getUserSubscriptionId());
        initUserReportsScrollController(
            userSubscriptionId: _getUserSubscriptionId());
        break;
      case 6:
        getUserFeedBack(userId);
        initFeedbackScrollController(userId);
        break;
    }
  }

  void _handleNotStartedSessionTabs(int sessionId, int programId) {
    switch (controller?.index) {
      case 0:
        getAllActivityFoldersInLecture();
        break;
      case 1:
        getSessionsUsingProgramId(programId: programId);
        initSessionsScrollController();
        break;
      case 2:
        getQuizzesUsingProgramId(programId: programId);
        initQuizzesScrollController();
        break;
      case 3:
        getSessionAssignments(sessionId: sessionId);
        initAssignmentsScrollController(sessionId: sessionId);
        break;
      case 4:
        getUserReports(userSubscriptionId: _getUserSubscriptionId());
        initUserReportsScrollController(
            userSubscriptionId: _getUserSubscriptionId());
        break;
      case 5:
        getUserFeedBack(userId);
        initFeedbackScrollController(userId);
        break;
    }
  }

  int _getUserSubscriptionId() {
    return getSessionDetailsEntities?.data?.users?.first.userSubscriptionId ??
        0;
  }

  @override
  Future<void> close() {
    controller?.dispose();
    _sessionContentScrollController.dispose();
    _sessionsScrollController.dispose();
    _quizzesScrollController.dispose();
    _assignmentsScrollController.dispose();
    _reportsScrollController.dispose();
    _feedbackScrollController.dispose();
    return super.close();
  }

  // ============================================
  // Session Details
  // ============================================
  void resetSessionDetails() {
    getSessionDetailsEntities = null;
  }

  void initSessionDetailsData() {
    isSessionStarted = getSessionDetailsEntities?.data?.status?.key ==
        LectureStatesEnum.started.requestValue;
    log("request value is ${LectureStatesEnum.started.requestValue}");
    log("Api Status Key value is ${getSessionDetailsEntities?.data?.status?.key}");
    length = isSessionStarted ? tabs.length : notStartedTabs.length;
    log("taps length $length");
    log("started session $isSessionStarted");
  }

  Future<void> getSessionDetails({required int sessionId}) async {
    usersList = [];
    getSessionDetailsLoading = true;
    emit(GetSessionDetailsLoadingState());
    var res = await getSessionDetailsUseCase.call(
      parameter: GetSessionDetailsParameters(sessionId),
    );
    res.fold(
      (l) {
        getSessionDetailsLoading = false;
        emit(GetSessionDetailsErrorState(errorMessage: l.message));
      },
      (r) {
        getSessionDetailsEntities = r;
        initSessionDetailsData();
        usersList.addAll(r.data?.users ?? []);
        getSessionDetailsLoading = false;
        emit(GetSessionDetailsSuccessState());
      },
    );
  }

  // ============================================
  // Session Content (Tab 0)
  // ============================================
  void initSessionContentScrollController({required int sessionId}) {
    _sessionContentScrollController.addListener(() {
      if (_sessionContentScrollController.position.pixels >=
          _sessionContentScrollController.position.maxScrollExtent * .9) {
        loadMoreSessionContent(sessionId: sessionId);
      }
    });
  }

  void fillCheckedContent() {
    final list = getSessionContentUsingSessionIdEntity?.data;
    checkedContent = list?.map((e) => e.checked ?? false).toList() ?? [];
  }

  void changeContentCheckValue(int index) {
    if (checkedContent[index]) return;
    checkedContent[index] = true;
    emit(ChangeCheckedContentValueState());
  }

  Future<void> getSessionContentUsingSessionId({
    required int sessionId,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentSessionContentPage = 1;
      getSessionContentUsingSessionIdLoader = true;
      hasMoreSessionContent = true;
      getSessionContentUsingSessionIdEntity = null;
      emit(GetSessionContentUsingSessionIdLoadingState());
    } else {
      if (isLoadingMoreSessionContent || !hasMoreSessionContent) return;
      isLoadingMoreSessionContent = true;
      emit(GetSessionContentUsingSessionIdLoadingMoreState());
    }

    var res = await getSessionContentUsingSessionIdUseCase.call(
      parameter: GetSessionContentUsingSessionIdParameters(
        sessionId: sessionId,
        currentPage: currentSessionContentPage,
        perPage: perSessionContentPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMoreSessionContent = false;
        if (isLoadMore) {
          emit(GetSessionContentUsingSessionIdLoadingMoreErrorState(
            errorMessage: l.message,
          ));
        } else {
          getSessionContentUsingSessionIdLoader = false;
          emit(GetSessionContentUsingSessionIdErrorState(
              errorMessage: l.message));
        }
      },
      (r) {
        isLoadingMoreSessionContent = false;
        if (isLoadMore && getSessionContentUsingSessionIdEntity != null) {
          if (r.data != null) {
            getSessionContentUsingSessionIdEntity!.data!.addAll(r.data!);
          }
        } else {
          getSessionContentUsingSessionIdEntity = r;
        }

        if (r.meta != null) {
          hasMoreSessionContent =
              currentSessionContentPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreSessionContent = (r.data?.length ?? 0) >= perSessionContentPage;
        }

        currentSessionContentPage++;
        getSessionContentUsingSessionIdLoader = false;
        fillCheckedContent();
        emit(GetSessionContentUsingSessionIdSuccessState());
      },
    );
  }

  void loadMoreSessionContent({required int sessionId}) {
    if (hasMoreSessionContent && !isLoadingMoreSessionContent) {
      getSessionContentUsingSessionId(sessionId: sessionId, isLoadMore: true);
    }
  }

  // ============================================
  // Add Session Content After Session
  // ============================================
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
              getSessionContentUsingSessionIdEntity?.data?[index].id.toString() ??
                  "",
        ),
      ),
    );
    res.fold(
      (l) {
        addSessionContentAfterSessionLoader = false;
        checkedContent[index] = false;
        emit(AddSessionContentAfterSessionErrorState(errorMessage: l.message));
      },
      (r) {
        noReturnDataEntity = r;
        addSessionContentAfterSessionLoader = false;
        emit(AddSessionContentAfterSessionSuccessState());
      },
    );
  }

  // ============================================
  // Activity Folders (Tab 1)
  // ============================================
  Future<void> getAllActivityFoldersInLecture({String? search}) async {
    activityFoldersLoading = true;
    emit(GetAllActivityFoldersLoadingState());

    final result = await getAllActivityFoldersUseCase.call(
      parameter: GetAllActivityFoldersParameters(search: search),
    );

    result.fold(
      (failure) {
        activityFoldersLoading = false;
        emit(GetAllActivityFoldersErrorState(failure.message));
      },
      (data) {
        activityFoldersLoading = false;
        activityFoldersEntity = data;
        emit(GetAllActivityFoldersSuccessState());
      },
    );
  }

  Future<void> getFolderById({required int folderId}) async {
    getFolderByIdLoader = true;
    emit(GetFolderByIdLoadingState());

    final result = await getFolderByIdUseCase.call(
      parameter: GetFolderByIdParameters(folderId: folderId),
    );

    result.fold(
      (failure) {
        getFolderByIdLoader = false;
        emit(GetFolderByIdErrorState(failure.message));
      },
      (data) {
        getFolderByIdLoader = false;
        getFolderByIdEntity = data;
        emit(GetFolderByIdSuccessState());
      },
    );
  }

  // ============================================
  // Word Wall Activity
  // ============================================
  Future<void> getWordWallById({
    required int activityId,
    required BuildContext context,
  }) async {
    getWordWallByIdLoader = true;
    emit(GetWordWallByIdLoadingState());

    try {
      final activity = await activityRepository.getActivityById(activityId);
      wordWallEntity = activity as WordWallEntity;
      getWordWallByIdLoader = false;
      emit(GetWordWallByIdSuccessState());
    } catch (e) {
      log("this is catching scope");
      getWordWallByIdLoader = false;
      log("this is the error ${e.toString()}");
      delightfulToast(message: e.toString(), context: context);
      emit(GetWordWallByIdErrorState(e.toString()));
    }
  }

  // ============================================
  // Media Activity
  // ============================================

  Future<void> getMediaById({
    required int activityId,
    required BuildContext context,
  }) async {
    getMediaByIdLoader = true;
    emit(GetMediaByIdLoadingState());

    try {
      final activityData = await activityRepository.getActivityById(activityId);
      
      if (activityData == null) {
        getMediaByIdLoader = false;
        emit(GetMediaByIdErrorState('Activity not found'));
        return;
      }

      if (activityData is MediaActivityEntity) {
        mediaActivityEntity = activityData;
        getMediaByIdLoader = false;
        emit(GetMediaByIdSuccessState());
      } else {
        getMediaByIdLoader = false;
        emit(GetMediaByIdErrorState('No media available for this activity'));
      }
    } catch (e) {
      getMediaByIdLoader = false;
      emit(GetMediaByIdErrorState(e.toString()));
    }
  }

  // ============================================
  // Flash Card Activity
  // ============================================
  Future<void> getFlashCardById({
    required int flashCardId,
    required BuildContext context,
  }) async {
    getFlashCardByIdLoader = true;
    emit(GetFlashCardByIdLoadingState());

    try {
      final activity = await activityRepository.getActivityById(flashCardId);
      flashCardEntity = activity as FlashCardEntity;
      getFlashCardByIdLoader = false;
      emit(GetFlashCardByIdSuccessState());
    } catch (e) {
      getFlashCardByIdLoader = false;
      delightfulToast(message: e.toString(), context: context);
      emit(GetFlashCardByIdErrorState(e.toString()));
    }
  }

  // ============================================
  // Assign User to Activity
  // ============================================
  Future<void> assignUserToActivity({
    required int activityId,
  }) async {
    assignUserToActivityLoader = true;
    emit(AssignUserToActivityLoadingState());
    final result = await assignUserToActivityUseCase.call(
      parameter: AssignUserToActivityParameters(
        activityId: activityId,
        userIds: [userId],
      ),
    );
    result.fold(
      (l) {
        assignUserToActivityLoader = false;
        emit(AssignUserToActivityErrorState(l.message));
      },
      (r) {
        assignUserToActivityEntity = r;
        assignUserToActivityLoader = false;
        emit(AssignUserToActivitySuccessState());
      },
    );
  }

  // ============================================
  // Search Activities & Folders
  // ============================================
  Future<void> searchActivityAndFolders({required String search}) async {
    searchActivityAndFoldersLoader = true;
    emit(SearchActivityAndFoldersLoadingState());
    log("search is $search");
    final result = await searchActivityAndFoldersUseCase.call(
      parameter: SearchActivityAndFoldersParameters(search: search),
    );
    result.fold(
      (l) {
        searchActivityAndFoldersLoader = false;
        emit(SearchActivityAndFoldersErrorState(l.message));
      },
      (r) {
        searchActivityAndFoldersEntity = r;
        log("var is ${searchActivityAndFoldersEntity?.data?.folders?.length}");
        log("r is ${r.data?.folders?.length}");
        searchActivityAndFoldersLoader = false;
        emit(SearchActivityAndFoldersSuccessState());
      },
    );
  }

  // ============================================
  // Get All Flash Cards
  // ============================================
  Future<void> getAllFlashCards({
    required int currentPage,
    required int perPage,
    required BuildContext context,
  }) async {
    getAllFlashCardsLoader = true;
    emit(GetAllFlashCardsLoadingState());

    final result = await getAllFlashCardsUseCase.call(
      parameter: PaginationParameters(
        currentPage: currentPage,
        perPage: perPage,
      ),
    );

    result.fold(
      (failure) {
        getAllFlashCardsLoader = false;
        emit(GetAllFlashCardsErrorState(failure.message));
      },
      (data) {
        getAllFlashCardsLoader = false;
        getAllFlashCardsEntity = data;
        emit(GetAllFlashCardsSuccessState());
      },
    );
  }

  // ============================================
  // Sessions / Timetable (Tab 2)
  // ============================================
  void initSessionsScrollController() {
    if (isInited) return;
    log("init more than once");
    _sessionsScrollController.addListener(() {
      if (_sessionsScrollController.position.pixels >=
          _sessionsScrollController.position.maxScrollExtent * .9) {
        loadMoreSessions();
      }
    });
    isInited = true;
  }

  Future<void> getSessionsUsingProgramId({
    required int programId,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentSessionsPage = 1;
      getSessionsUsingProgramIdLoader = true;
      hasMoreSessions = true;
      getSessionsUsingProgramIdEntities = null;
      emit(GetSessionUsingProgramIdLoadingState());
    } else {
      if (isLoadingMoreSessions || !hasMoreSessions) return;
      isLoadingMoreSessions = true;
      emit(GetSessionUsingProgramIdLoadingMoreState());
    }

    var res = await getSessionsUsingProgramIdUseCase.call(
      parameter: GetSessionsUsingProgramIdParameters(
        programId: programId,
        currentPage: currentSessionsPage,
        perPage: perSessionsPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMoreSessions = false;
        if (isLoadMore) {
          emit(GetSessionUsingProgramIdLoadingMoreErrorState(
            errorMessage: l.message,
          ));
        } else {
          getSessionsUsingProgramIdLoader = false;
          emit(GetSessionUsingProgramIdErrorState(errorMessage: l.message));
        }
      },
      (r) {
        isLoadingMoreSessions = false;
        if (isLoadMore && getSessionsUsingProgramIdEntities != null) {
          if (r.data != null) {
            getSessionsUsingProgramIdEntities!.data!.addAll(r.data!);
          }
        } else {
          getSessionsUsingProgramIdEntities = r;
        }
        if (r.meta != null) {
          hasMoreSessions = currentSessionsPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreSessions = (r.data?.length ?? 0) >= perSessionsPage;
        }

        currentSessionsPage++;
        getSessionsUsingProgramIdLoader = false;
        emit(GetSessionUsingProgramIdSuccessState());
      },
    );
  }

  void loadMoreSessions() {
    if (hasMoreSessions && !isLoadingMoreSessions) {
      getSessionsUsingProgramId(programId: currentProgramId, isLoadMore: true);
    }
  }

  // ============================================
  // Quizzes (Tab 3)
  // ============================================
  void initQuizzesScrollController() {
    _quizzesScrollController.addListener(() {
      if (_quizzesScrollController.position.pixels >=
          _quizzesScrollController.position.maxScrollExtent * .9) {
        loadMoreQuizzes();
      }
    });
  }

  Future<void> getQuizzesUsingProgramId({
    required int programId,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentQuizzesPage = 1;
      getProgramQuizzesUsingProgramIdLoader = true;
      hasMoreQuizzes = true;
      getProgramQuizzesUsingProgramIdEntities = null;
      emit(GetProgramQuizzesUsingProgramIdLoadingState());
    } else {
      if (isLoadingMoreQuizzes || !hasMoreQuizzes) return;
      isLoadingMoreQuizzes = true;
      emit(GetProgramQuizzesUsingProgramIdLoadingMoreState());
    }

    var res = await getProgramQuizzesUsingProgramIdUsecase.call(
      parameter: GetProgramQuizzesUsingProgramIdParameters(
        programId: programId,
        currentPage: currentQuizzesPage,
        perPage: perQuizzesPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMoreQuizzes = false;
        if (isLoadMore) {
          emit(GetProgramQuizzesUsingProgramIdLoadingMoreErrorState(
            errorMessage: l.message,
          ));
        } else {
          getProgramQuizzesUsingProgramIdLoader = false;
          emit(GetProgramQuizzesUsingProgramIdErrorState(errorMessage: l.message));
        }
      },
      (r) {
        isLoadingMoreQuizzes = false;
        if (isLoadMore && getProgramQuizzesUsingProgramIdEntities != null) {
          if (r.data != null) {
            getProgramQuizzesUsingProgramIdEntities!.data!.addAll(r.data!);
          }
        } else {
          getProgramQuizzesUsingProgramIdEntities = r;
        }

        if (r.meta != null) {
          hasMoreQuizzes = currentQuizzesPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreQuizzes = (r.data?.length ?? 0) >= perQuizzesPage;
        }

        currentQuizzesPage++;
        getProgramQuizzesUsingProgramIdLoader = false;
        emit(GetProgramQuizzesUsingProgramIdSuccessState());
      },
    );
  }

  void loadMoreQuizzes() {
    if (hasMoreQuizzes && !isLoadingMoreQuizzes) {
      getQuizzesUsingProgramId(programId: currentProgramId, isLoadMore: true);
    }
  }

  // ============================================
  // Assignments (Tab 4)
  // ============================================
  void initAssignmentsScrollController({required int sessionId}) {
    _assignmentsScrollController.addListener(() {
      if (_assignmentsScrollController.position.pixels >=
          _assignmentsScrollController.position.maxScrollExtent * .9) {
        loadMoreAssignments(sessionId: sessionId);
      }
    });
  }

  Future<void> getSessionAssignments({
    required int sessionId,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentAssignmentsPage = 1;
      getSessionAssignmentsLoader = true;
      hasMoreAssignments = true;
      getSessionAssignmentsEntities = null;
      emit(GetSessionAssignmentsLoadingState());
    } else {
      if (isLoadingMoreAssignments || !hasMoreAssignments) return;
      isLoadingMoreAssignments = true;
      emit(GetSessionAssignmentsLoadingMoreState());
    }

    var res = await getSessionAssignmentUsecase.call(
      parameter: GetSessionAssignmentsParameters(
        sessionId: sessionId,
        currentPage: currentAssignmentsPage,
        perPage: perAssignmentsPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMoreAssignments = false;
        if (isLoadMore) {
          emit(GetSessionAssignmentsLoadingMoreErrorState(errorMessage: l.message));
        } else {
          getSessionAssignmentsLoader = false;
          emit(GetSessionAssignmentsErrorState(errorMessage: l.message));
        }
      },
      (r) {
        isLoadingMoreAssignments = false;
        if (isLoadMore && getSessionAssignmentsEntities != null) {
          if (r.data != null) {
            getSessionAssignmentsEntities!.data!.addAll(r.data!);
          }
        } else {
          getSessionAssignmentsEntities = r;
        }

        if (r.meta != null) {
          hasMoreAssignments = currentAssignmentsPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreAssignments = (r.data?.length ?? 0) >= perAssignmentsPage;
        }

        currentAssignmentsPage++;
        getSessionAssignmentsLoader = false;
        emit(GetSessionAssignmentsSuccessState());
      },
    );
  }

  void loadMoreAssignments({required int sessionId}) {
    if (hasMoreAssignments && !isLoadingMoreAssignments) {
      getSessionAssignments(sessionId: sessionId, isLoadMore: true);
    }
  }

  // ============================================
  // Reports (Tab 5)
  // ============================================
  void initUserReportsScrollController({required int userSubscriptionId}) {
    _reportsScrollController.addListener(() {
      if (_reportsScrollController.position.pixels >=
          _reportsScrollController.position.maxScrollExtent) {
        loadMoreReports(userSubscriptionId: userSubscriptionId);
      }
    });
  }

  void loadMoreReports({required int userSubscriptionId}) {
    executeLoadMore(
      paginationState: reportsPagination,
      loadFunction: ({bool isLoadMore = false}) => getUserReports(
        isLoadMore: isLoadMore,
        userSubscriptionId: userSubscriptionId,
      ),
    );
  }

  Future<void> getUserReports({
    required int userSubscriptionId,
    bool isLoadMore = false,
  }) async {
    executePagination<GeneralReportsEntity, GeneralReportsEntity>(
      paginationState: reportsPagination,
      apiCall: ({required currentPage, required perPage}) async {
        return await getUserReportsUseCase.call(
          parameter: GetUserReportsParameters(
            userId: userSubscriptionId,
            perPage: perPage,
            currentPage: currentPage,
          ),
        );
      },
      onSuccess: (response, existing) {
        if (isLoadMore && existing != null) {
          if (response.data != null) {
            existing.data!.addAll(response.data!);
          }
          if (response.meta != null) {
            existing.meta = response.meta;
          }
        } else {
          reportsPagination.data = response;
        }
      },
      hasMoreChecker: (response) {
        if (response.meta != null) {
          return hasMoreFromMeta(response.meta, reportsPagination.currentPage);
        }
        return hasMoreFromDataLength(response.data, reportsPagination.perPage);
      },
      onLoadingStart: () => emit(GetSessionReportsLoadingState()),
      onLoadMoreStart: () => emit(GetSessionReportsLoadingMoreState()),
      onError: (errorMessage) =>
          emit(GetSessionReportsErrorState(errorMessage: errorMessage)),
      onLoadMoreError: (errorMessage) => emit(
        GetSessionReportsLoadingMoreErrorState(errorMessage: errorMessage),
      ),
      onSuccessEmit: () => emit(GetSessionReportsSuccessState()),
    );
  }

  // ============================================
  // Report Questions
  // ============================================
  @override
  Future<void> getReportQuestions({
    required int meetingSessionId,
    required int reportForId,
    required String reportForType,
    required int reportMakerId,
    required String reportMakerType,
  }) async {
    _getReportQuestionsLoader = true;
    emit(GetReportQuestionsLoadingState());

    final result = await getReportQuestionsUseCase.call(
      parameter: GetQuizQuestionsParameters(
        meetingSessionId: meetingSessionId,
        reportForId: reportForId,
        reportForType: reportForType,
        reportMakerId: reportMakerId,
        reportMakerType: reportMakerType,
      ),
    );

    result.fold(
      (failure) {
        _getReportQuestionsLoader = false;
        emit(GetReportQuestionsErrorState(errorMessage: failure.message));
      },
      (data) {
        _getReportQuestionsLoader = false;
        reportQuestionsEntity = data;
        emit(GetReportQuestionsSuccessState());
      },
    );
  }

  // ============================================
  // User Feedback (Tab 6)
  // ============================================
  void initFeedbackScrollController(int userId) {
    _feedbackScrollController.addListener(() {
      if (_feedbackScrollController.position.pixels >=
          _feedbackScrollController.position.maxScrollExtent * .9) {
        loadMoreFeedback(userId);
      }
    });
  }

  Future<void> getUserFeedBack(int userId, {bool isLoadMore = false}) async {
    if (!isLoadMore) {
      currentFeedbackPage = 1;
      getFeedbackLoader = true;
      hasMoreFeedback = true;
      getUserFeedbackEntities = null;
      emit(GetUserFeedbackLoadingState());
    } else {
      if (isLoadingMoreFeedback || !hasMoreFeedback) return;
      isLoadingMoreFeedback = true;
      emit(GetUserFeedbackLoadingMoreState());
    }

    final res = await getUserFeedbackUseCase.call(
      parameter: GetUserFeedbackParameters(
        userId: userId,
        currentPage: currentFeedbackPage,
        perPage: perFeedbackPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMoreFeedback = false;
        if (isLoadMore) {
          emit(GetUserFeedbackLoadingMoreErrorState(errorMessage: l.message));
        } else {
          getFeedbackLoader = false;
          emit(GetUserFeedbackErrorState(errorMessage: l.message));
        }
      },
      (r) {
        isLoadingMoreFeedback = false;
        if (isLoadMore && getUserFeedbackEntities != null) {
          if (r.data != null) {
            getUserFeedbackEntities!.data!.addAll(r.data!);
          }
        } else {
          getUserFeedbackEntities = r;
        }

        if (r.meta != null) {
          hasMoreFeedback = currentFeedbackPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreFeedback = (r.data?.length ?? 0) >= perFeedbackPage;
        }

        currentFeedbackPage++;
        getFeedbackLoader = false;
        emit(GetUserFeedbackSuccesState());
      },
    );
  }

  void loadMoreFeedback(int userId) {
    if (hasMoreFeedback && !isLoadingMoreFeedback) {
      getUserFeedBack(userId, isLoadMore: true);
    }
  }

  // ============================================
  // Cancel Session
  // ============================================
  void changeCancelReasonIndex(int index) {
    cancelReasonIndex = index;
    emit(CancelReasonIndexState());
  }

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

  // ============================================
  // Folders Navigation (Public API - used externally)
  // ============================================
  void navigateToFolder(FileItem folder) {
    if (folder.isFolder && folder.children != null) {
      currentItems = folder.children!;
      pathHistory.add(folder.name);
      folderIdHistory.add(folder.id);
      emit(NavigateToFolderState());
    }
  }

  void navigateBack() {
    if (pathHistory.length > 1) {
      pathHistory.removeLast();
      folderIdHistory.removeLast();

      if (pathHistory.length == 1) {
        currentItems = getRootItems();
      } else {
        currentItems = _findFolderById(folderIdHistory.last);
      }
      emit(NavigateBackFolderState());
    }
  }

  void initFolderRoot() {
    currentItems = getRootItems();
    emit(InitRootFolderState());
  }

  List<FileItem> getRootItems() {
    List<FileItem> items = [];
    if (activityFoldersEntity?.data != null) {
      for (var folder in activityFoldersEntity!.data!) {
        if (folder.parentId == null) {
          var folderItem = _buildFolderItem(folder);
          var filteredChildren = _filterByProgramId(folderItem.children ?? []);
          if (filteredChildren.isNotEmpty || folderItem.isFolder) {
            items.add(FileItem(
              id: folderItem.id,
              name: folderItem.name,
              isFolder: folderItem.isFolder,
              modifiedDate: folderItem.modifiedDate,
              children: filteredChildren.isEmpty ? null : filteredChildren,
              fileIcon: folderItem.fileIcon,
              activityType: folderItem.activityType,
              programId: null,
            ));
          }
        }
      }
    }
    return items;
  }

  List<FileItem> _filterByProgramId(List<FileItem> items) {
    if (currentProgramId <= 0) return items;
    
    return items.where((item) {
      if (item.isFolder && item.children != null) {
        return true;
      }
      return item.programId == null || item.programId == currentProgramId;
    }).map((item) {
      if (item.isFolder && item.children != null) {
        return FileItem(
          id: item.id,
          name: item.name,
          isFolder: item.isFolder,
          modifiedDate: item.modifiedDate,
          children: _filterByProgramId(item.children ?? []),
          fileIcon: item.fileIcon,
          activityType: item.activityType,
          programId: item.programId,
        );
      }
      return item;
    }).toList();
  }

  List<FileItem> _findFolderById(String folderId) {
    if (folderId == 'root') {
      return getRootItems();
    }
    if (activityFoldersEntity?.data != null) {
      for (var folder in activityFoldersEntity!.data!) {
        if (folder.id.toString() == folderId) {
          return _buildFolderItem(folder).children ?? [];
        }
      }
    }
    return getRootItems();
  }

  FileItem _buildFolderItem(GetAllActivityFoldersDatumEntity folder) {
    List<FileItem> folderChildren = [];
    if (folder.children != null && folder.children!.isNotEmpty) {
      for (var child in folder.children!) {
        var fullChildFolder = activityFoldersEntity!.data!.firstWhere(
          (f) => f.id == child.id,
          orElse: () => GetAllActivityFoldersDatumModel.fromJson({
            'id': child.id,
            'name': child.name,
            'parentId': child.parentId,
            'fullPath': child.fullPath,
            'parent': child.parent,
            'children': [],
            'activities': [],
          }),
        );
        folderChildren.add(_buildFolderItem(fullChildFolder));
      }
    }

    if (folder.activities != null && folder.activities!.isNotEmpty) {
      for (var activity in folder.activities!) {
        folderChildren.add(
          FileItem(
            id: activity.id.toString(),
            name:
                "${activity.title ?? ''} (${getActivityTypeLabel(activity.activityType)})",
            isFolder: false,
            modifiedDate: DateTime.now(),
            fileIcon: getActivityIcon(activity.activityType),
            activityType: activity.activityType,
            programId: activity.programId,
          ),
        );
      }
    }

    return FileItem(
      id: folder.id.toString(),
      name: folder.name ?? "مجلد",
      isFolder: true,
      modifiedDate: DateTime.now(),
      children: folderChildren.isEmpty ? null : folderChildren,
    );
  }

  IconData getActivityIcon(String? activityType) {
    switch (activityType) {
      case 'word_wall':
        return Icons.grid_on;
      case 'flash_card':
        return Icons.style;
      case 'file':
        return Icons.insert_drive_file;
      case 'media':
        return Icons.play_circle_outline;
      default:
        return Icons.description;
    }
  }

  String getActivityTypeLabel(String? activityType) {
    switch (activityType) {
      case 'word_wall':
        return 'جدار الكلمات';
      case 'flash_card':
        return 'بطاقات تعليمية';
      case 'file':
        return 'ملف';
      case 'media':
        return 'وسائط';
      default:
        return 'نشاط';
    }
  }
}