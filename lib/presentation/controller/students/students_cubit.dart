import 'dart:developer';
import 'package:eazifly/core/enums/search_by_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/search_system/searchable_interface.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/assignments_entity.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/make_feedback_read_entities.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
import 'package:eazifly/domain/use_cases/get_my_students.dart';
import 'package:eazifly/domain/use_cases/get_student_assignment_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_feedback_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_quizzes_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_reports_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_sessions_usecase.dart';
import 'package:eazifly/domain/use_cases/make_feedback_read_usecase.dart';
import 'package:eazifly/domain/use_cases/show_user_profile_usecase.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:quick_log/quick_log.dart';
import '../../../domain/entities/general_entities/taps_entities/quiz_entities.dart';
import '../../../domain/entities/general_entities/taps_entities/session_list_entities.dart';
import '../../../domain/entities/show_report_questions_entity.dart';
import '../../../domain/use_cases/show_report_question_usecase.dart';
import '../common/generic_pagination_mixin.dart';

class StudentsCubit extends Cubit<StudentsState>
    with GenericPaginationMixin
    implements Searchable {
  StudentsCubit({
    required this.getMyStudentsUsecase,
    required this.showUserProfileUsecase,
    required this.getUserFeedbackUsecase,
    required this.getUserSessionUsecase,
    required this.getStudentAssignmentUsecase,
    required this.getUserQuizzesUsecase,
    required this.makeFeedbackReadUsecase,
    required this.getUserReportsUseCase,
    required this.getReportQuestionsUseCase,
  }) : super(StudentsInitial());

  static StudentsCubit get(BuildContext context) => BlocProvider.of(context);

  final GetMyStudentsUseCase getMyStudentsUsecase;
  final ShowUserProfileUsecase showUserProfileUsecase;
  final GetUserFeedbackUsecase getUserFeedbackUsecase;
  final GetUserSessionsUseCase getUserSessionUsecase;
  final GetStudentAssignmentUseCase getStudentAssignmentUsecase;
  final GetUserQuizzesUseCase getUserQuizzesUsecase;
  final MakeFeedbackReadUsecase makeFeedbackReadUsecase;
  final GetUserReportsUseCase getUserReportsUseCase;
  final ShowReportQuestionsUsecase getReportQuestionsUseCase;

  // Controllers
  TabController? controller;
  SlidableController? slideableController;

  // States
  List<bool> isReadNote = [];
  bool isNextLect = false;

  // Loaders (keeping only non-paginated loaders)
  bool getUserProfileLoader = false;
  bool getQuizzesLoader = false;
  bool getAssignmentLoader = false;
  bool getFeedbackLoader = false;
  bool makeFeedbackReadLoader = false;
  bool getReportQuestionsLoader = false;

  // Data (non-paginated)
  var tabs = [
    "الإحصائيات",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];
  ShowUserProfileEntities? userProfileEntities;
  GeneralFeedbacksListEntities? getUserFeedbackEntities;
  GeneralQuizzesListEntity? getUserQuizzesEntities;
  GeneralAssignmentsListEntity? getStudentAssignmentEntities;
  MakeFeedbackReadEntities? makeFeedbackReadEntities;
  ShowReportQuestionsEntity? reportQuestionsEntity;

  Logger logger = const Logger("StudentsCubit");

  // ==================== PAGINATION STATES ====================
  /// Reports Pagination
  late final reportsPagination = PaginationState<GeneralReportsEntity>(
    perPage: 10,
  );

  GeneralReportsEntity? get getUserReportsEntity => reportsPagination.data;

  bool get getReportsLoader => reportsPagination.isLoading;

  /// Students Pagination
  late final studentsPagination = PaginationState<GetMyStudentsEntity>(
    perPage: 10,
  );

  GetMyStudentsEntity? get studentsEntities => studentsPagination.data;

  bool get getStudentsLoader => studentsPagination.isLoading;

  /// User Sessions Pagination
  late final userSessionsPagination =
      PaginationState<GeneralSessionsListEntity>(perPage: 10);

  GeneralSessionsListEntity? get getUserSessionsEntities =>
      userSessionsPagination.data;

  bool get getSessionsLoader => userSessionsPagination.isLoading;

  // ==================== SCROLL CONTROLLERS ====================

  final ScrollController _studentsScrollController = ScrollController();

  ScrollController get studentsScrollController => _studentsScrollController;
  final ScrollController _reportsScrollController = ScrollController();

  ScrollController get reportsScrollController => _studentsScrollController;

  final ScrollController _studentSessionScrollController = ScrollController();

  ScrollController get studentSessionScrollController =>
      _studentSessionScrollController;

  // ==================== INIT METHODS ====================

  void initController({
    required int programId,
    required int userId,
    required int userSubscriptionId,
    required TickerProvider vsync,
  }) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(() {
        if (controller!.indexIsChanging) emit(InitControllerState());
        switch (controller?.index) {
          case 1:
            getUserSessions(programId: programId, userId: userId);
            initStudentSessionsScrollController(
              programId: programId,
              userId: userId,
            );
            break;
          case 2:
            getUserQuizzes(programId: programId, userId: userId);
            break;
          case 3:
            getStudentAssignment(programId: programId, userId: userId);
            break;
          case 4:
            getUserReports(userSubscriptionId: userSubscriptionId);
            initUserReportsScrollController(userSubscriptionId: userSubscriptionId);
            break;
          case 5:
            getUserFeedBack(userId);
            break;
          default:
        }
      });
  }

  void initslidablecontroller(TickerProvider vsync) {
    slideableController = SlidableController(vsync);
  }

  void initStudentSessionsScrollController({
    required int programId,
    required int userId,
  }) {
    _studentSessionScrollController.addListener(() {
      if (_studentSessionScrollController.position.pixels >=
          _studentSessionScrollController.position.maxScrollExtent) {
        loadMoreUserSessions(programId: programId, userId: userId);
      }
    });
  }

  void initUserReportsScrollController({required int userSubscriptionId}) {
    _reportsScrollController.addListener(() {
      if (_reportsScrollController.position.pixels >=
          _reportsScrollController.position.maxScrollExtent) {
        loadMoreReports(userSubscriptionId: userSubscriptionId);
      }
    });
  }

  // ==================== STUDENTS PAGINATION ====================

  Future<void> getMyStudents({
    required BuildContext context,
    bool isLoadMore = false,
    String? name,
    String? phone,
  }) async {
    await executePagination<GetMyStudentsEntity, GetMyStudentsEntity>(
      paginationState: studentsPagination,
      isLoadMore: isLoadMore,
      apiCall: ({required currentPage, required perPage}) async {
        return await getMyStudentsUsecase.call(
          parameter: GetMyStudentsParameters(
            perPage: perPage,
            currentPage: currentPage,
            name: name,
            phone: phone,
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
          studentsPagination.data = response;
        }
      },
      hasMoreChecker: (response) {
        if (response.meta != null) {
          return hasMoreFromMeta(response.meta, studentsPagination.currentPage);
        }
        return hasMoreFromDataLength(response.data, studentsPagination.perPage);
      },
      onLoadingStart: () => emit(GetMyStudentsLoadingState()),
      onLoadMoreStart: () => emit(GetMyStudentsLoadingMoreState()),
      onError: (errorMessage) {
        emit(GetMyStudentsErrorState(errorMessage: errorMessage));
        delightfulToast(message: errorMessage, context: context);
      },
      onLoadMoreError: (errorMessage) {
        emit(GetMyStudentsLoadingMoreErrorState(errorMessage: errorMessage));
      },
      onSuccessEmit: () => emit(GetMyStudentsSuccessState()),
    );
  }

  void loadMoreStudents({required BuildContext context}) {
    executeLoadMore(
      paginationState: studentsPagination,
      loadFunction: ({bool isLoadMore = false}) =>
          getMyStudents(context: context, isLoadMore: isLoadMore),
    );
  }

  // ==================== USER SESSIONS PAGINATION ====================

  Future<void> getUserSessions({
    required int programId,
    required int userId,
    bool isLoadMore = false,
  }) async {
    await executePagination<
      GeneralSessionsListEntity,
      GeneralSessionsListEntity
    >(
      paginationState: userSessionsPagination,
      isLoadMore: isLoadMore,
      apiCall: ({required currentPage, required perPage}) async {
        return await getUserSessionUsecase.call(
          parameter: GetUserSessionParameters(
            userId: userId,
            programId: programId,
            currentPage: currentPage,
            perPage: perPage,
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
          userSessionsPagination.data = response;
        }
      },
      hasMoreChecker: (response) {
        if (response.meta != null) {
          return hasMoreFromMeta(
            response.meta,
            userSessionsPagination.currentPage,
          );
        }
        return hasMoreFromDataLength(
          response.data,
          userSessionsPagination.perPage,
        );
      },
      onLoadingStart: () => emit(GetUserFeedbackLoadingState()),
      onLoadMoreStart: () => emit(GetUserSessionsLoadMoreState()),
      onError: (errorMessage) =>
          emit(GetUserSessionsErrorState(errorMessage: errorMessage)),
      onLoadMoreError: (errorMessage) =>
          emit(GetUserSessionsLoadMoreErrorState(errorMessage: errorMessage)),
      onSuccessEmit: () => emit(GetUserSessionsSuccesState()),
    );
  }

  void loadMoreUserSessions({required int programId, required int userId}) {
    executeLoadMore(
      paginationState: userSessionsPagination,
      loadFunction: ({bool isLoadMore = false}) => getUserSessions(
        programId: programId,
        userId: userId,
        isLoadMore: isLoadMore,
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

  void loadMoreReports({required int userSubscriptionId}) {
    executeLoadMore(
      paginationState: reportsPagination,
      loadFunction: ({bool isLoadMore = false}) =>
          getUserReports(isLoadMore: isLoadMore, userSubscriptionId: userSubscriptionId),
    );
  }

  // ==================== NON-PAGINATED METHODS ====================

  Future<void> openSlidable() async => await slideableController?.openTo(.3);

  Future<void> closeSlidable() async => await slideableController?.close();

  void changeNextLect() {
    isNextLect = !isNextLect;
    emit(ChangeNextLectState());
  }

  void initIsReadList() {
    final list = getUserFeedbackEntities?.data ?? [];
    isReadNote = list.map((e) => e.isRead ?? false).toList();
  }

  Future<void> getUserProfile({
    required int userId,
    required int programId,
  }) async {
    getUserProfileLoader = true;
    emit(GetUserProfileLoadingState());
    final res = await showUserProfileUsecase.call(
      parameter: UserProfileParameters(userId: userId, programId: programId),
    );
    res.fold(
      (l) {
        getUserProfileLoader = false;
        emit(GetUserProfileErrorState(errorMessage: l.message));
      },
      (r) {
        userProfileEntities = r;
        getUserProfileLoader = false;
        emit(GetUserProfileSuccessState());
      },
    );
  }

  Future<void> getUserFeedBack(int userId) async {
    getFeedbackLoader = true;
    emit(GetUserFeedbackLoadingState());
    final res = await getUserFeedbackUsecase.call(
      parameter: GetUserFeedbackParameters(
        userId: userId,
        currentPage: 1,
        perPage: 10,
      ),
    );
    res.fold(
      (l) {
        getFeedbackLoader = false;
        emit(GetUserFeedbackErrorState(errorMessage: l.message));
      },
      (r) {
        getFeedbackLoader = false;
        getUserFeedbackEntities = r;
        initIsReadList();
        emit(GetUserFeedbackSuccesState());
      },
    );
  }

  Future<void> getUserQuizzes({
    required int programId,
    required int userId,
  }) async {
    getQuizzesLoader = true;
    emit(GetUserQuizzesLoadingState());
    final res = await getUserQuizzesUsecase.call(
      parameter: GetUserQuizzesParameters(userId: userId, programId: programId),
    );
    res.fold((l) => emit(GetUserQuizzesErrorState(errorMessage: l.message)), (
      r,
    ) {
      getUserQuizzesEntities = r;
      emit(GetUserQuizzesSuccessState());
    });
    getQuizzesLoader = false;
  }

  Future<void> getStudentAssignment({
    required int programId,
    required int userId,
  }) async {
    getAssignmentLoader = true;
    emit(GetStudentAssignmentLoadingState());
    final res = await getStudentAssignmentUsecase.call(
      parameter: GetStudentAssignmentParameters(
        userId: userId,
        programId: programId,
      ),
    );
    res.fold(
      (l) => emit(GetStudentAssignmentErrorState(errorMessage: l.message)),
      (r) {
        getStudentAssignmentEntities = r;
        emit(GetStudentAssignmentSuccessState());
      },
    );
    getAssignmentLoader = false;
  }

  void makeFeedbackRead(int index) async {
    if (isReadNote[index]) return;

    isReadNote[index] = true;
    makeFeedbackReadLoader = true;
    emit(MakeFeedBackReadLoadingState());

    final result = await makeFeedbackReadUsecase.call(
      parameter: MakeFeedbackReadParameters(
        feedbackId: getUserFeedbackEntities?.data?[index].id ?? -1,
      ),
    );

    result.fold(
      (l) {
        isReadNote[index] = false;
        emit(MakeFeedBackReadErrorState(errorMessage: l.message));
      },
      (r) {
        makeFeedbackReadEntities = r;
        emit(MakeFeedBackReadSuccessState());
      },
    );
    makeFeedbackReadLoader = false;
  }

  Future<void> getReportQuestions({required int index,}) async {

    log("this is index $index");
    log(
      "this is report maker ${int.tryParse(getUserReportsEntity?.data?[index].reportMakerId ?? "") ?? 0}",
    );
    log(
      "this is report for ${getUserReportsEntity?.data?[index].reportForId ?? "0"}",
    );
    log(
      "this is session id ${getUserReportsEntity?.data?[index].meetingSessionId ?? "0"}",
    );
    getReportQuestionsLoader = true;
    emit(GetReportQuestionsLoadingState());

    final result = await getReportQuestionsUseCase.call(
      parameter: GetQuizQuestionsParameters(
        meetingSessionId:
            int.tryParse(
              getUserReportsEntity?.data?[index].meetingSessionId ?? "0",
            ) ??
            0,
        reportForId:
            int.tryParse(
              getUserReportsEntity?.data?[index].reportForId ?? "0",
            ) ??
            0,
        reportForType: getUserReportsEntity?.data?[index].reportForType ?? "",
        reportMakerId:
            int.tryParse(
              getUserReportsEntity?.data?[index].reportMakerId ?? "",
            ) ??
            -1,
        reportMakerType:
            getUserReportsEntity?.data?[index].reportMakerType ?? "",
      ),
    );

    result.fold(
      (failure) {
        getReportQuestionsLoader = false;
        emit(GetReportQuestionsErrorState(errorMessage: failure.message));
      },
      (data) {
        getReportQuestionsLoader = false;
        reportQuestionsEntity = data;
        log("${data.data?.first.program}");
        log(
          "${int.tryParse(getUserReportsEntity?.data?[index].reportMakerId ?? "") ?? 0}",
        );
        log(getUserReportsEntity?.data?[index].reportForId ?? "0");

        emit(GetReportQuestionsSuccessState());
      },
    );
  }

  // ==================== SEARCH INTERFACE ====================

  @override
  bool canSearch() => searchController.text.length >= 3;

  @override
  String currentSearchType = SearchByEnum.name.requestValue;

  @override
  final searchController = TextEditingController();

  String get studentSearchType => currentSearchType;

  @override
  void changeSearchType(String type) {
    currentSearchType = type;
    emit(ChangeStudentSearchType(type: type));
  }

  @override
  void executeSearch(BuildContext context) {
    getMyStudents(context: context);
  }

  // ==================== DISPOSE ====================

  @override
  Future<void> close() {
    _studentSessionScrollController.dispose();
    _studentsScrollController.dispose();
    controller?.dispose();
    slideableController?.dispose();
    _reportsScrollController.dispose();
    return super.close();
  }
}
