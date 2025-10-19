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

class StudentsCubit extends Cubit<StudentsState> implements Searchable {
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

  // Controllers
  TabController? controller;
  SlidableController? slidablecontroller;

  // States
  List<bool> isReadNote = [];
  bool isNextLect = false;

  // Loaders
  bool getSessionsLoader = false;
  bool getStudentsLoader = false;
  bool getUserProfileLoader = false;
  bool getQuizzesLoader = false;
  bool getAssignmentLoader = false;
  bool getFeedbackLoader = false;
  bool makeFeedbackReadLoader = false;

  // Data
  var tabs = [
    "الإحصائيات",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];
  GetMyStudentsEntity? studentsEntities;
  ShowUserProfileEntities? userProfileEntities;
  GeneralFeedbacksListEntities? getUserFeedbackEntities;
  GeneralSessionsListEntity? getUserSessionsEntities;
  GeneralQuizzesListEntity? getUserQuizzesEntities;
  GeneralAssignmentsListEntity? getStudentAssignmentEntities;
  MakeFeedbackReadEntities? makeFeedbackReadEntities;

  Logger logger = const Logger("StudentsCubit");

  void initController({
    required int programId,
    required int userId,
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
            getUserReports(userId: userId);
            break;
          case 5:
            getUserFeedBack(userId);
            break;
          default:
        }
      });
  }

  GeneralReportsEntity? getUserReportsEntity;
  GetUserReportsUseCase getUserReportsUseCase;
  bool getUserReportsLoader = false;

  Future<void> getUserReports({required int userId}) async {
    getUserReportsLoader = true;
    emit(GetSessionReportsLoadingState());
    var res = await getUserReportsUseCase.call(
      parameter: GetUserReportsParameters(userId: userId),
    );
    res.fold(
      (l) {
        getUserReportsLoader = false;
        log("left");
        emit(GetSessionReportsErrorState(errorMessage: l.message));
      },
      (r) {
        getUserReportsEntity = r;
        log("right");
        getUserReportsLoader = false;
        emit(GetSessionReportsSuccessState());
      },
    );
  }

  void initslidablecontroller(TickerProvider vsync) {
    slidablecontroller = SlidableController(vsync);
  }

  Future<void> openSlidable() async => await slidablecontroller?.openTo(.3);

  Future<void> closeSlidable() async => await slidablecontroller?.close();

  void changeNextLect() {
    isNextLect = !isNextLect;
    emit(ChangeNextLectState());
  }

  void initIsReadList() {
    final list = getUserFeedbackEntities?.data ?? [];
    isReadNote = list.map((e) => e.isRead ?? false).toList();
  }

  int currentStudentPage = 1;
  final int perStudentPage = 10;
  bool hasMoreStudentData = true;
  bool isLoadingMoreStudents = false;
  final ScrollController _studentsScrollController = ScrollController();

  ScrollController get studentsScrollController => _studentsScrollController;

  Future<void> getMyStudents({
    required BuildContext context,
    bool isLoadMore = false,
    String? name,
    String? phone,
  }) async {
    if (!isLoadMore) {
      currentStudentPage = 1;
      hasMoreStudentData = true;
      studentsEntities = null;
      getStudentsLoader = true;
      emit(GetMyStudentsLoadingState());
    } else {
      if (isLoadingMoreStudents || !hasMoreStudentData) return;
      isLoadingMoreStudents = true;
      emit(GetMyStudentsLoadingMoreState());
    }
    final res = await getMyStudentsUsecase.call(
      parameter: GetMyStudentsParameters(
        perPage: perStudentPage,
        currentPage: currentStudentPage,
        name: name,
        phone: phone,
      ),
    );
    res.fold(
      (l) {
        isLoadingMoreStudents = false;
        if (isLoadMore) {
          emit(GetMyStudentsLoadingMoreErrorState(errorMessage: l.message));
        } else {
          getStudentsLoader = false;
          emit(GetMyStudentsErrorState(errorMessage: l.message));
          delightfulToast(message: l.message, context: context);
        }
      },
      (r) {
        isLoadingMoreStudents = false;

        if (isLoadMore && studentsEntities != null) {
          if (r.data != null) {
            studentsEntities!.data!.addAll(r.data!);
          }
          if (r.meta != null) {
            studentsEntities!.meta = r.meta;
          }
        } else {
          studentsEntities = r;
        }

        if (r.meta != null) {
          hasMoreStudentData = currentStudentPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreStudentData = (r.data?.length ?? 0) >= perStudentPage;
        }

        currentStudentPage++;

        log("students Length: ${studentsEntities?.data?.length}");

        getStudentsLoader = false;
        emit(GetMyStudentsSuccessState());
      },
    );
  }

  void loadMoreStudents({required BuildContext context}) {
    if (hasMoreStudentData && !isLoadingMoreStudents) {
      getMyStudents(context: context, isLoadMore: true);
    }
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

  final ScrollController _studentSessionScrollController = ScrollController();

  ScrollController get studentSessionScrollController =>
      _studentSessionScrollController;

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

  int currentPage = 1;
  final int perPage = 10;
  bool hasMoreData = true;
  bool isLoadingMore = false;

  Future<void> getUserSessions({
    required int programId,
    required int userId,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      getSessionsLoader = true;
      currentPage = 1;
      getUserSessionsEntities = null;
      hasMoreData = true;
      emit(GetUserFeedbackLoadingState());
    } else {
      if (isLoadingMore || !hasMoreData) return;
      isLoadingMore = true;
      emit(GetUserSessionsLoadMoreState());
    }

    final res = await getUserSessionUsecase.call(
      parameter: GetUserSessionParameters(
        userId: userId,
        programId: programId,
        currentPage: currentPage,
        perPage: perPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMore = false;
        if (isLoadMore) {
          emit(GetUserSessionsLoadMoreErrorState(errorMessage: l.message));
        } else {
          getSessionsLoader = false;
          emit(GetUserSessionsErrorState(errorMessage: l.message));
        }
      },
      (r) {
        isLoadingMore = false;
        if (isLoadMore && getUserSessionsEntities != null) {
          if (r.data != null) {
            getUserSessionsEntities!.data!.addAll(r.data!);
          }
          if (r.meta != null) {
            getUserSessionsEntities!.meta = r.meta;
          }
        } else {
          getUserSessionsEntities = r;
        }

        if (r.meta != null) {
          hasMoreData = currentPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreData = (r.data?.length ?? 0) >= perPage;
        }
        currentPage++;
        log("User Sessions Length: ${getUserSessionsEntities?.data?.length}");
        getSessionsLoader = false;
        emit(GetUserSessionsSuccesState());
      },
    );
  }

  void loadMoreUserSessions({required int programId, required int userId}) {
    if (hasMoreData && !isLoadingMore) {
      getUserSessions(programId: programId, userId: userId, isLoadMore: true);
    }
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

  bool getReportQuestionsLoader = false;
  ShowReportQuestionsEntity? reportQuestionsEntity;
  ShowReportQuestionsUsecase getReportQuestionsUseCase;

  Future<void> getReportQuestions({required int index}) async {
    log(
      "this is report maker ${int.tryParse(getUserReportsEntity?.data?[index].reportMakerId ?? "") ?? 0}",
    );
    log(
      "this is report for ${getUserReportsEntity?.data?[index].reportForId ?? "0"}",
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

  @override
  Future<void> close() {
    _studentSessionScrollController.dispose();
    controller?.dispose();
    slidablecontroller?.dispose();
    return super.close();
  }

  @override
  bool canSearch() {
    return searchController.text.length >= 3;
  }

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
}
