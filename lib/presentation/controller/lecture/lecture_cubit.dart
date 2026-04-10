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
import 'package:eazifly/domain/entities/activities/get_activity_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:eazifly/domain/entities/activities/get_folder_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/search/search_activity_and_folders_entity.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_session_content_using_session_id_entity.dart';
import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/use_cases/activities/assign_user_to_activity.dart';
import 'package:eazifly/domain/use_cases/activities/flashcards/get_all_flashcads_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/get_activity_by_id_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/get_all_activity_folders_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/get_folder_by_id_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/search/search_activity_and_folders_usecase.dart';
import 'package:eazifly/domain/use_cases/add_meeting_session_content_after_session.dart';
import 'package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';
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
    // required this.getActivityByIdUseCase,
    required this.assignUserToActivityUseCase,
    required this.getReportQuestionsUseCase,
    required this.searchActivityAndFoldersUseCase,
    required this.getAllFlashCardsUseCase,
    required this.activityRepository,
    required this.getUserReportsUseCase,
  }) : super(LectureInitial());
  final GetUserReportsUseCase getUserReportsUseCase;

  // Folders Ui Logic
  List<FileItem> currentItems = [];
  List<String> pathHistory = ['الأنشطة'];
  List<String> folderIdHistory = ['root'];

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
        // البحث عن المجلد الصحيح في التاريخ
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
          items.add(_buildFolderItem(folder));
        }
      }
    }

    return items;
  }

  List<FileItem> _findFolderById(String folderId) {
    if (folderId == 'root') {
      return getRootItems();
    }

    // البحث في جميع الفولدرات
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

    // إضافة الأنشطة (activities)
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

  // End Of Folders Ui Logic

  static LectureCubit get(context) => BlocProvider.of(context);
  TabController? controller;
  int userId = -1;

  void fillUserId(int val) {
    userId = val;
  }

  int currentProgramId = -1;

  fillCurrentProgramId(int id) {
    currentProgramId = id;
  }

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
    "الانشطة",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];

  // تعديل initController
  void initController({required TickerProvider vsync, required int sessionId}) {
    int programId = getSessionDetailsEntities?.data?.programId ?? 0;
    fillCurrentProgramId(programId);
    controller = TabController(length: length ?? 0, vsync: vsync)
      ..addListener(() {
        if (controller!.indexIsChanging) {
          emit(TabIndexState());
        }

        int programId = getSessionDetailsEntities?.data?.programId ?? 0;
        fillCurrentProgramId(programId);

        if (isSessionStarted) {
          _handleStartedSessionTabs(sessionId, programId);
        } else {
          _handleNotStartedSessionTabs(sessionId, programId);
        }
      });
  }

  void _handleStartedSessionTabs(int sessionId, int programId) {
    switch (controller?.index) {
      case 0:
        getSessionContentUsingSessionId(sessionId: sessionId);
        initSessionContentScrollController(sessionId: sessionId);
        break;
      case 1:
        getAllActivityFoldersInLecture();
        // getGamesCategories();
        // getGames(programId: programId);
        // initGamesScrollController();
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
        getUserReports(
          userSubscriptionId:
          getSessionDetailsEntities
              ?.data
              ?.users
              ?.first
              .userSubscriptionId ??
              0,
        );
        initUserReportsScrollController(
          userSubscriptionId:
          getSessionDetailsEntities
              ?.data
              ?.users
              ?.first
              .userSubscriptionId ??
              0,
        );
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
        getUserReports(
          userSubscriptionId:
          getSessionDetailsEntities
              ?.data
              ?.users
              ?.first
              .userSubscriptionId ??
              0,
        );
        initUserReportsScrollController(
          userSubscriptionId:
          getSessionDetailsEntities
              ?.data
              ?.users
              ?.first
              .userSubscriptionId ??
              0,
        );
        break;
      case 5:
        getUserFeedBack(userId);
        initFeedbackScrollController(userId);
        break;
    }
  }

  @override
  Future<void> close() {
    controller?.dispose();
    // _gamesCategoriesScrollController.dispose();
    // _gamesScrollController.dispose();
    _sessionContentScrollController.dispose();
    _sessionsScrollController.dispose();
    _quizzesScrollController.dispose();
    _assignmentsScrollController.dispose();
    _reportsScrollController.dispose();
    _feedbackScrollController.dispose();
    return super.close();
  }

  // ============================================
  // Tab 0: Session Content
  // ============================================
  GetSessionContentUsingSessionIdEntity? getSessionContentUsingSessionIdEntity;
  GetSessionContentUsingSessionIdUseCase getSessionContentUsingSessionIdUseCase;
  bool getSessionContentUsingSessionIdLoader = false;
  bool isLoadingMoreSessionContent = false;
  bool hasMoreSessionContent = false;
  int currentSessionContentPage = 1;
  static const perSessionContentPage = 10;
  List<bool> checkedContent = [];

  final ScrollController _sessionContentScrollController = ScrollController();

  ScrollController get sessionContentScrollController =>
      _sessionContentScrollController;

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
          emit(
            GetSessionContentUsingSessionIdLoadingMoreErrorState(
              errorMessage: l.message,
            ),
          );
        } else {
          getSessionContentUsingSessionIdLoader = false;
          emit(
            GetSessionContentUsingSessionIdErrorState(errorMessage: l.message),
          );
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
          hasMoreSessionContent =
              (r.data?.length ?? 0) >= perSessionContentPage;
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
  // Tab 1: Folders
  // ============================================
  GetAllActivityFoldersEntity? activityFoldersEntity;
  final GetAllActivityFoldersUseCase getAllActivityFoldersUseCase;

  bool activityFoldersLoading = false;

  Future<void> getAllActivityFoldersInLecture({String? search}) async {
    activityFoldersLoading = true;
    emit(GetAllActivityFoldersLoadingState());

    final result = await getAllActivityFoldersUseCase.call(
      parameter: GetAllActivityFoldersParameters(search: search),
    );

    result.fold(
          (failure) {
        activityFoldersLoading = false;
        // delightfulToast(message: failure.message, context: context);
        emit(GetAllActivityFoldersErrorState(failure.message));
      },
          (data) {
        activityFoldersLoading = false;
        activityFoldersEntity = data;
        emit(GetAllActivityFoldersSuccessState());
      },
    );
  }

  GetFolderByIdUsecase getFolderByIdUseCase;
  bool getFolderByIdLoader = false;
  GetFolderByIdEntity? getFolderByIdEntity;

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

  // Get Activity By Id
  // bool getActivityByIdLoader = false;
  // GetActivityByIdEntity? getActivityByIdEntity;
  // GetActivityByIdUseCase getActivityByIdUseCase;
  //
  // Future<void> getActivityById({required int activityId}) async {
  //   getActivityByIdLoader = true;
  //   emit(GetActivityByIdLoadingState());
  //
  //   final result = await getActivityByIdUseCase.call(
  //     parameter: GetActivityByIdParameters(activityId: activityId),
  //   );
  //
  //   result.fold(
  //         (failure) {
  //       getActivityByIdLoader = false;
  //       emit(GetActivityByIdErrorState(failure.message));
  //     },
  //         (data) {
  //       getActivityByIdLoader = false;
  //       getActivityByIdEntity = data;
  //       emit(GetActivityByIdSuccessState());
  //     },
  //   );
  // }

  // ============================================
  // Activity Repository (replaces getWordWallByIdUseCase,
  // getFlashCardByIdUseCase, getMediaByIdUseCase)
  // Uses ActivityFactory internally — one call handles all types
  // ============================================
  final IActivityRepository activityRepository;

  bool getWordWallByIdLoader = false;
  WordWallEntity? wordWallEntity;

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

  // Get Media By Id
  bool getMediaByIdLoader = false;
  MediaActivityEntity? mediaActivityEntity;

  Future<void> getMediaById({
    required int activityId,
    required BuildContext context,
  }) async {
    getMediaByIdLoader = true;
    emit(GetMediaByIdLoadingState());

    try {
      final activity = await activityRepository.getActivityById(activityId);
      mediaActivityEntity = activity as MediaActivityEntity;
      getMediaByIdLoader = false;
      emit(GetMediaByIdSuccessState());
    } catch (e) {
      getMediaByIdLoader = false;
      delightfulToast(message: e.toString(), context: context);
      emit(GetMediaByIdErrorState(e.toString()));
    }
  }

  bool assignUserToActivityLoader = false;
  AssignUserToActivityUseCase assignUserToActivityUseCase;
  NoReturnDataEntity? assignUserToActivityEntity;

  Future<void> assignUserToActivity({
    required int activityId,
    // required List<int> userIds,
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

  bool searchActivityAndFoldersLoader = false;
  SearchActivityAndFoldersUseCase searchActivityAndFoldersUseCase;
  SearchActivityAndFoldersEntity? searchActivityAndFoldersEntity;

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

  // Get Flash Card By Id
  bool getFlashCardByIdLoader = false;
  FlashCardEntity? flashCardEntity;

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

  // Get All Flash Cards
  bool getAllFlashCardsLoader = false;
  GetAllFlashCardsEntity? getAllFlashCardsEntity;
  GetAllFlashCardsUseCase getAllFlashCardsUseCase;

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

  // GetGamesEntity? getGamesEntity;
  // GetGamesUseCase getGamesUseCase;
  // bool getGamesLoader = false;
  // bool isLoadingMoreGames = false;
  // bool hasMoreGames = false;
  // int currentGamesPage = 1;
  // static const perGamesPage = 10;

  // final ScrollController _gamesScrollController = ScrollController();

  // ScrollController get gamesScrollController => _gamesScrollController;
  // bool isGamesScrollControllerInited = false;

  // void initGamesScrollController() {
  //   if (isGamesScrollControllerInited) return;

  //   _gamesScrollController.addListener(() {
  //     if (_gamesScrollController.position.pixels >=
  //         _gamesScrollController.position.maxScrollExtent * .9) {
  //       loadMoreGames();
  //     }
  //   });

  //   isGamesScrollControllerInited = true;
  // }

  // Future<void> getGames({
  //   bool isLoadMore = false,
  //   required int programId,
  // }) async {
  //   if (!isLoadMore) {
  //     currentGamesPage = 1;
  //     getGamesLoader = true;
  //     hasMoreGames = true;
  //     getGamesEntity = null;
  //     emit(GetGamesLoadingState());
  //   } else {
  //     if (isLoadingMoreGames || !hasMoreGames) return;
  //     isLoadingMoreGames = true;
  //     emit(GetGamesLoadingMoreState());
  //   }

  //   final res = await getGamesUseCase.call(
  //     parameter: GetGamesParameters(
  //       programId: programId,
  //       currentPage: currentGamesPage,
  //       perPage: perGamesPage,
  //     ),
  //   );

  //   res.fold(
  //     (l) {
  //       isLoadingMoreGames = false;
  //       if (isLoadMore) {
  //         emit(GetGamesLoadingMoreErrorState(errorMessage: l.message));
  //       } else {
  //         getGamesLoader = false;
  //         emit(GetGamesErrorState(errorMessage: l.message));
  //       }
  //     },
  //     (r) {
  //       log(
  //         "📦 Games API Response - Current: ${r.meta?.currentPage}, Last: ${r.meta?.lastPage}",
  //       );
  //       log("📦 Games count: ${r.data?.length}");

  //       isLoadingMoreGames = false;

  //       if (isLoadMore && getGamesEntity != null) {
  //         if (r.data != null) {
  //           getGamesEntity!.data!.addAll(r.data!);
  //         }
  //         if (r.meta != null) {
  //           getGamesEntity!.meta = r.meta;
  //         }
  //       } else {
  //         getGamesEntity = r;
  //       }

  //       if (r.meta != null) {
  //         int apiCurrentPage = r.meta!.currentPage ?? currentGamesPage;
  //         int apiLastPage = r.meta!.lastPage ?? 1;

  //         currentGamesPage = apiCurrentPage + 1;

  //         hasMoreGames = apiCurrentPage < apiLastPage;
  //       } else {
  //         hasMoreGames = (r.data?.length ?? 0) >= perGamesPage;
  //         currentGamesPage++;
  //       }

  //       getGamesLoader = false;
  //       emit(GetGamesSuccessState());
  //     },
  //   );
  // }

  // void loadMoreGames() {
  //   if (hasMoreGames && !isLoadingMoreGames) {
  //     getGames(programId: currentProgramId, isLoadMore: true);
  //   }
  // }

  // ============================================
  //  Games Categories (API مستقل)
  // ============================================
  // GetGamesCategoriesEntity? getGamesCategoriesEntity;
  // GetGamesCategoriesUseCase getGamesCategoriesUseCase;
  // bool getGamesCategoriesLoader = false;
  // bool isLoadingMoreGamesCategories = false;
  // bool hasMoreGamesCategories = false;
  // int currentGamesCategoriesPage = 1;
  // static const perGamesCategoriesPage = 10;

  // final ScrollController _gamesCategoriesScrollController = ScrollController();

  // ScrollController get gamesCategoriesScrollController =>
  //     _gamesCategoriesScrollController;
  // bool isGamesCategoriesScrollControllerInitiated = false;

  // void initGamesCategoriesScrollController() {
  //   if (isGamesCategoriesScrollControllerInitiated) return;

  //   _gamesCategoriesScrollController.addListener(() {
  //     if (_gamesCategoriesScrollController.position.pixels >=
  //         _gamesCategoriesScrollController.position.maxScrollExtent * .9) {
  //       loadMoreGamesCategories();
  //     }
  //   });

  //   isGamesCategoriesScrollControllerInitiated = true;
  // }

  // Future<void> getGamesCategories({bool isLoadMore = false}) async {
  //   if (!isLoadMore) {
  //     currentGamesCategoriesPage = 1;
  //     getGamesCategoriesLoader = true;
  //     hasMoreGamesCategories = true;
  //     getGamesCategoriesEntity = null;
  //     emit(GetGamesCategoriesLoadingState());
  //   } else {
  //     if (isLoadingMoreGamesCategories || !hasMoreGamesCategories) return;
  //     isLoadingMoreGamesCategories = true;
  //     emit(GetGamesCategoriesLoadingMoreState());
  //   }

  //   final res = await getGamesCategoriesUseCase.call(
  //     parameter: PaginationParameters(
  //       currentPage: currentGamesCategoriesPage,
  //       perPage: perGamesCategoriesPage,
  //     ),
  //   );

  //   res.fold(
  //     (l) {
  //       isLoadingMoreGamesCategories = false;
  //       if (isLoadMore) {
  //         emit(
  //           GetGamesCategoriesLoadingMoreErrorState(errorMessage: l.message),
  //         );
  //       } else {
  //         getGamesCategoriesLoader = false;
  //         emit(GetGamesCategoriesErrorState(errorMessage: l.message));
  //       }
  //     },
  //     (r) {
  //       log(
  //         "📦 Categories API Response - Current: ${r.meta?.currentPage}, Last: ${r.meta?.lastPage}",
  //       );
  //       log("📦 Categories count: ${r.data?.length}");

  //       isLoadingMoreGamesCategories = false;

  //       if (isLoadMore && getGamesCategoriesEntity != null) {
  //         if (r.data != null) {
  //           getGamesCategoriesEntity!.data!.addAll(r.data!);
  //         }
  //         if (r.meta != null) {
  //           getGamesCategoriesEntity!.meta = r.meta;
  //         }
  //       } else {
  //         getGamesCategoriesEntity = r;
  //       }

  //       if (r.meta != null) {
  //         int apiCurrentPage =
  //             r.meta!.currentPage ?? currentGamesCategoriesPage;
  //         int apiLastPage = r.meta!.lastPage ?? 1;

  //         currentGamesCategoriesPage = apiCurrentPage + 1;

  //         hasMoreGamesCategories = apiCurrentPage < apiLastPage;
  //       } else {
  //         hasMoreGamesCategories =
  //             (r.data?.length ?? 0) >= perGamesCategoriesPage;
  //         currentGamesCategoriesPage++;
  //       }

  //       getGamesCategoriesLoader = false;

  //       // بناء قائمة الـ categories بعد جلبها
  //       buildCategoriesList();

  //       emit(GetGamesCategoriesSuccessState());
  //     },
  //   );
  // }

  // void loadMoreGamesCategories() {
  //   if (hasMoreGamesCategories && !isLoadingMoreGamesCategories) {
  //     getGamesCategories(isLoadMore: true);
  //   }
  // }

  // // ============================================
  // // Filtering Games Logic
  // // ============================================

  // // قائمة الـ categories المتاحة (من الـ API المستقل)
  // List<GamesModel> availableCategories = [];

  // // الـ category المختار حالياً
  // GamesModel? selectedCategory;

  // /// بناء قائمة الـ categories من الـ API
  // void buildCategoriesList() {
  //   if (getGamesCategoriesEntity?.data == null) {
  //     availableCategories = [];
  //     return;
  //   }

  //   // نسخ الـ categories من الـ entity
  //   availableCategories = List.from(getGamesCategoriesEntity!.data!);

  //   // ترتيب الـ categories حسب العنوان
  //   availableCategories.sort((a, b) {
  //     String titleA = a.title ?? "";
  //     String titleB = b.title ?? "";
  //     return titleA.compareTo(titleB);
  //   });

  //   log("📋 Available categories: ${availableCategories.length}");
  //   for (var cat in availableCategories) {
  //     log("   - ${cat.title} (ID: ${cat.id})");
  //   }
  // }

  /// الألعاب المفلترة حسب الـ category المختار
  // List<GamesDatumModel> get filteredGames {
  //   if (getGamesEntity?.data == null) return [];

  //   // لو مفيش category مختار، ارجع كل الألعاب
  //   if (selectedCategory == null) {
  //     return getGamesEntity!.data!;
  //   }

  //   // فلتر الألعاب اللي تنتمي للـ category المختار
  //   // كل لعبة عندها category object جواها
  //   return getGamesEntity!.data!.where((game) {
  //     if (game.category == null) return false;
  //     return game.category!.id == selectedCategory!.id;
  //   }).toList();
  // }

  /// عدد الألعاب المفلترة
  // int get filteredGamesCount => filteredGames.length;

  // /// اختيار category معين
  // void selectCategory(GamesModel? category) {
  //   selectedCategory = category;

  //   log(
  //     "🎯 Selected category: ${category?.title ?? 'All'} (ID: ${category?.id})",
  //   );
  //   log("🎮 Filtered games count: $filteredGamesCount");

  //   // الرجوع لأول الليستة
  //   if (_gamesScrollController.hasClients) {
  //     _gamesScrollController.jumpTo(0);
  //   }

  //   emit(CategorySelectedState());
  // }

  /// مسح الفلتر وعرض كل الألعاب
  // void clearFilter() {
  //   selectedCategory = null;

  //   log("🎯 Filter cleared - showing all games");

  //   if (_gamesScrollController.hasClients) {
  //     _gamesScrollController.jumpTo(0);
  //   }

  //   emit(CategorySelectedState());
  // }

  /// التحقق من وجود ألعاب في category معين
  // bool hasCategoryGames(GamesModel category) {
  //   if (getGamesEntity?.data == null) return false;

  //   return getGamesEntity!.data!.any((game) {
  //     return game.category?.id == category.id;
  //   });
  // }

  /// الحصول على عدد الألعاب في category معين
  // int getCategoryGamesCount(GamesModel category) {
  //   if (getGamesEntity?.data == null) return 0;

  //   return getGamesEntity!.data!.where((game) {
  //     return game.category?.id == category.id;
  //   }).length;
  // }

  // ============================================
  // Helper Methods
  // ============================================

  /// جلب كل البيانات مرة واحدة (للاستخدام عند فتح الصفحة)
  // Future<void> initializeGamesScreen({required int programId}) async {
  //   log("🚀 Initializing games screen...");

  //   // 1. جلب الـ categories أولاً
  //   await getGamesCategories();

  //   // 2. ثم جلب الألعاب
  //   await getGames(programId: programId);

  //   log("✅ Games screen initialized");
  // }

  // /// إعادة تحميل كل البيانات
  // Future<void> refreshAllData({required int programId}) async {
  //   log("🔄 Refreshing all data...");

  //   selectedCategory = null;

  //   await Future.wait([getGamesCategories(), getGames(programId: programId)]);

  //   log("✅ Data refreshed");
  // }

  /// البحث عن category بالـ ID
  // GamesModel? getCategoryById(int categoryId) {
  //   try {
  //     return availableCategories.firstWhere((cat) => cat.id == categoryId);
  //   } catch (e) {
  //     return null;
  //   }
  // }

  /// البحث عن category بالعنوان
  // GamesModel? getCategoryByTitle(String title) {
  //   try {
  //     return availableCategories.firstWhere(
  //       (cat) => cat.title?.toLowerCase() == title.toLowerCase(),
  //     );
  //   } catch (e) {
  //     return null;
  //   }
  // }

  // ============================================
  // Tab 2: Sessions (Timetable)
  // ============================================
  GeneralSessionsListEntity? getSessionsUsingProgramIdEntities;
  GetSessionsUsingProgramIdUsecase getSessionsUsingProgramIdUseCase;
  bool getSessionsUsingProgramIdLoader = false;
  bool isLoadingMoreSessions = false;
  bool hasMoreSessions = false;
  int currentSessionsPage = 1;
  static const perSessionsPage = 10;

  final ScrollController _sessionsScrollController = ScrollController();

  ScrollController get sessionsScrollController => _sessionsScrollController;
  bool isInited = false;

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
          emit(
            GetSessionUsingProgramIdLoadingMoreErrorState(
              errorMessage: l.message,
            ),
          );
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
  // Tab 3: Quizzes
  // ============================================
  GeneralQuizzesListEntity? getProgramQuizzesUsingProgramIdEntities;
  GetProgramQuizzesUsingProgramIdUsecase getProgramQuizzesUsingProgramIdUsecase;
  bool getProgramQuizzesUsingProgramIdLoader = false;
  bool isLoadingMoreQuizzes = false;
  bool hasMoreQuizzes = false;
  int currentQuizzesPage = 1;
  static const perQuizzesPage = 10;

  final ScrollController _quizzesScrollController = ScrollController();

  ScrollController get quizzesScrollController => _quizzesScrollController;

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
          emit(
            GetProgramQuizzesUsingProgramIdLoadingMoreErrorState(
              errorMessage: l.message,
            ),
          );
        } else {
          getProgramQuizzesUsingProgramIdLoader = false;
          emit(
            GetProgramQuizzesUsingProgramIdErrorState(errorMessage: l.message),
          );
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
  // Tab 4: Assignments
  // ============================================
  GeneralAssignmentsListEntity? getSessionAssignmentsEntities;
  GetSessionAssignmentsUseCase getSessionAssignmentUsecase;
  bool getSessionAssignmentsLoader = false;
  bool isLoadingMoreAssignments = false;
  bool hasMoreAssignments = false;
  int currentAssignmentsPage = 1;
  static const perAssignmentsPage = 10;

  final ScrollController _assignmentsScrollController = ScrollController();

  ScrollController get assignmentsScrollController =>
      _assignmentsScrollController;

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
          emit(
            GetSessionAssignmentsLoadingMoreErrorState(errorMessage: l.message),
          );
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
  // Tab 5: Reports
  // ============================================
  // GeneralReportsEntity? getSessionReportsEntity;
  // GetSessionReportsUseCase getSessionReportsUsecase;
  // bool getSessionReportsLoader = false;
  // bool isLoadingMoreReports = false;
  // bool hasMoreReports = false;
  // int currentReportsPage = 1;
  // static const perReportsPage = 10;
  late final reportsPagination = PaginationState<GeneralReportsEntity>(
    perPage: 10,
  );

  GeneralReportsEntity? get getUserReportsEntity => reportsPagination.data;

  bool get getReportsLoader => reportsPagination.isLoading;

  final ScrollController _reportsScrollController = ScrollController();

  ScrollController get reportsScrollController => _reportsScrollController;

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

  final ShowReportQuestionsUsecase getReportQuestionsUseCase;

  @override
  bool get getReportQuestionsLoader => _getReportQuestionsLoader;
  bool _getReportQuestionsLoader = false;

  @override
  ShowReportQuestionsEntity? reportQuestionsEntity;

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
  // Tab 6: User Feedback
  // ============================================
  GeneralFeedbacksListEntities? getUserFeedbackEntities;
  final GetUserFeedbackUsecase getUserFeedbackUseCase;
  bool getFeedbackLoader = false;
  bool isLoadingMoreFeedback = false;
  bool hasMoreFeedback = false;
  int currentFeedbackPage = 1;
  static const perFeedbackPage = 10;

  final ScrollController _feedbackScrollController = ScrollController();

  ScrollController get feedbackScrollController => _feedbackScrollController;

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
  // Rest of the code (cancel session, session details, etc.)
  // ============================================

  int cancelReasonIndex = -1;

  changeCancelReasonIndex(int index) {
    cancelReasonIndex = index;
    emit(CancelReasonIndexState());
  }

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

  void updateUserIndex(int index) {
    userIndex = index;
  }

  PageController usersPageViewController = PageController();

  void increase(int index) {
    index++;
    emit(IncrementUserIndexState());
  }

  void resetSessionDetails() {
    getSessionDetailsEntities = null;
  }

  bool isSessionStarted = false;
  int? length;

  initSessionDetailsData() {
    isSessionStarted =
        getSessionDetailsEntities?.data?.status?.key ==
            LectureStatesEnum.started.requestValue;
    log("request value is ${LectureStatesEnum.started.requestValue}");
    log(
      "Api Status Key value is ${getSessionDetailsEntities?.data?.status?.key}",
    );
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
}