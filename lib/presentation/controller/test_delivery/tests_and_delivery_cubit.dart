import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/home/edit/quizzes/get_home_quizzes.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/get_assignment_details.dart';
import 'package:eazifly/domain/entities/get_assignment_details_entities.dart';
import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_quiz_entities.dart';
import 'package:eazifly/domain/entities/get_quiz_users_answers_entities.dart';
import 'package:eazifly/domain/entities/get_user_assignment_entities.dart';
import 'package:eazifly/domain/use_cases/get_assignment_details_usecase.dart';
import 'package:eazifly/domain/use_cases/get_home_quizzes_usecase.dart';
import 'package:eazifly/domain/use_cases/get_quiz_usecase.dart';
import 'package:eazifly/domain/use_cases/get_quiz_users_answer_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_assignment_usecase.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/tests.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

class TestsAndDeliveryCubit extends Cubit<TestsAndDeliveryState> {
  TestsAndDeliveryCubit({
    required this.getUserAssignmentUsecase,
    required this.getHomeQuizzesUsecase,
    required this.getAssignmentDetailsUsecase,
    required this.getQuizUsecase,
    required this.getQuizUsersAnswerUsecase,
  }) : super(TestsAndDeliveryInitial());

  static TestsAndDeliveryCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  final tabs = ["الاختبارات", 'التسليمات'];

  ///! files
  final Map<String, bool> _isDownloading = {};
  final Map<String, double> _downloadingProgress = {};
  final Map<String, String> _downloadedFiles =
      {}; // key: fileUrl, value: local path
  Future<void> _downloadAndOpenPdf({
    required String fileUrl,
    required String title,
    required BuildContext context,
  }) async {
    try {
      _isDownloading[fileUrl] = true;
      _downloadingProgress[fileUrl] = 0.0;
      emit(DownLoadPdfLoadingState());

      final directory = await getApplicationDocumentsDirectory();
      final fileName = "${title.replaceAll(RegExp(r'[^\w\s-]'), "")}.pdf";
      final filePath = "${directory.path}/$fileName";

      Dio dio = Dio();
      await dio.download(
        fileUrl,
        filePath,
        onReceiveProgress: (count, total) {
          if (total != -1) {
            _downloadingProgress[fileUrl] = count / total;
            emit(DownLoadPdfLoadingState());
          }
        },
      );
      _downloadedFiles[fileUrl] = filePath;
      _isDownloading[fileUrl] = false;
      _downloadingProgress[fileUrl] = 1.0;
      emit(DownLoadPdfSuccessState());
      if (context.mounted) {
        await _openDownloadedFile(filePath: filePath, context: context);
      }
    } catch (e) {
      _isDownloading[fileUrl] = false;
      _downloadingProgress.remove(fileUrl);
      emit(DownLoadPdfErrorState());
      if (context.mounted) {
        delightfulToast(message: 'فشل في تحميل الملف: $e', context: context);
      }
    }
  }

  Future<void> _openDownloadedFile({
    required String filePath,
    required BuildContext context,
  }) async {
    try {
      final result = await OpenFile.open(filePath);
      if (result.type != ResultType.done) {
        if (context.mounted) {
          delightfulToast(
            message: 'لا يوجد تطبيق مناسب لفتح هذا الملف',
            context: context,
          );
        }
      }
    } catch (e) {
      if (!context.mounted) {
        return;
      }
      delightfulToast(message: 'فشل في فتح الملف: $e', context: context);
    }
  }

  Future<void> openFile({
    required String fileUrl,
    required String fileType,
    required BuildContext context,
    required String title,
  }) async {
    try {
      if (_downloadedFiles.containsKey(fileUrl)) {
        await _openDownloadedFile(
          filePath: _downloadedFiles[fileUrl]!,
          context: context,
        );
        return;
      }

      switch (fileType.toLowerCase()) {
        case "pdf":
          await _downloadAndOpenPdf(
            fileUrl: fileUrl,
            title: title,
            context: context,
          );
          break;

        default:
          delightfulToast(context: context, message: "نوع الملف غير مدعوم");
      }
    } catch (e) {
      if (context.mounted) {
        delightfulToast(message: 'حدث خطأ في فتح الملف: $e', context: context);
      }
    }
  }

  int tapbarIndex = 0;

  void changeTapbarIndex(index) {
    tapbarIndex = index;
    emit(ChangeTapBarIndexState());
  }

  List<Widget> body = [const TestScreen(), const DeliveryScreen()];

  //! ################## API #################
  GetUserAssignmentUsecase getUserAssignmentUsecase;
  GetUserAssignmentEntities? getUserAssignmentEntities;
  bool getAssignmentsLoader = false;

  void getUserAssignemt() async {
    getAssignmentsLoader = true;
    emit(GetUserAssignmentLoadingState());
    var res = await getUserAssignmentUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        getAssignmentsLoader = false;
        emit(GetUserAssignmentErrorState(errorMessage: l.message));
      },
      (r) {
        getUserAssignmentEntities = r;
        getAssignmentsLoader = false;

        emit(GetUserAssignmentSuccessState());
      },
    );
  }

  GetAssignmentDetailsUsecase getAssignmentDetailsUsecase;
  GetAssignmentDetailsEntities? getAssignmentDetailsEntities;
  bool getAssignmentsDetailsLoader = false;

  void getAssignemtDetails({
    required int assignmentId,
    // required BuildContext context,
  }) async {
    assignmentList = [];
    getAssignmentsDetailsLoader = true;
    emit(GetUserAssignmentLoadingState());
    var res = await getAssignmentDetailsUsecase.call(
      parameter: GetAssignmentDetailsParameters(assignmentId: assignmentId),
    );
    res.fold(
      (l) {
        getAssignmentsDetailsLoader = false;
        emit(GetUserAssignmentErrorState(errorMessage: l.message));
      },
      (r) {
        getAssignmentDetailsEntities = r;
        getAssignmentsDetailsLoader = false;
        emit(GetUserAssignmentSuccessState());
        assignmentList.addAll(r.data ?? []);
      },
    );
  }

  GetHomeQuizzesEntities? getHomeQuizzesEntities;
  GetHomeQuizzesUsecase getHomeQuizzesUsecase;
  bool getQuizzesLoader = false;
  int currentPage = 1;
  bool hasMoreData = true;
  bool isLoadingMore = false;
  List<GetHomeQuizzesDatumModel> allQuizzes = [];

  void getHomeQuizzes({int page = 1, bool isLoadMore = false}) async {
    log("🔄 Starting getHomeQuizzes - page: $page, isLoadMore: $isLoadMore");

    if (isLoadMore) {
      if (isLoadingMore || !hasMoreData) {
        log(
          "❌ Blocking load more - isLoadingMore: $isLoadingMore, hasMoreData: $hasMoreData",
        );
        return;
      }
      isLoadingMore = true;
      log("⏳ Setting isLoadingMore to true");
      emit(GetHomeQuizzesLoadingMoreState());
    } else {
      getQuizzesLoader = true;
      allQuizzes.clear();
      currentPage = 1;
      hasMoreData = true;
      log("🔄 Refreshing - cleared ${allQuizzes.length} items");
      emit(GetHomeQuizzesLoadingState());
    }

    var res = await getHomeQuizzesUsecase.call(
      parameter: HomeQuizzesParameter(currentPage: page, perPage: 10),
    );

    res.fold(
      (l) {
        log("❌ API Error: ${l.message}");
        if (isLoadMore) {
          isLoadingMore = false;
          emit(GetHomeQuizzesLoadMoreErrorState(errorMessage: l.message));
        } else {
          getQuizzesLoader = false;
          emit(GetHomeQuizzesErrorState(errorMessage: l.message));
        }
      },
      (r) {
        log("✅ API Success - received ${r.data?.length ?? 0} items");
        log(
          "📊 Meta: currentPage=${r.meta?.currentPage}, lastPage=${r.meta?.lastPage}",
        );

        if (isLoadMore) {
          isLoadingMore = false;

          // إضافة البيانات الجديدة
          // int oldLength = allQuizzes.length;
          if (r.data != null && r.data!.isNotEmpty) {
            allQuizzes.addAll(r.data!);
            log(
              "📈 Added ${r.data!.length} items. Total: ${allQuizzes.length}",
            );
          }

          // فحص إذا كانت هناك بيانات أخرى
          bool isLastPage =
              (r.meta?.currentPage ?? 0) >= (r.meta?.lastPage ?? 0);
          bool noNewData = r.data == null || r.data!.isEmpty;

          if (isLastPage || noNewData) {
            hasMoreData = false;
            log("🚫 No more data available");
          }

          emit(GetHomeQuizzesLoadMoreSuccessState());
        } else {
          getQuizzesLoader = false;
          getHomeQuizzesEntities = r;
          allQuizzes = List.from(r.data ?? []);
          log("🆕 Initial load: ${allQuizzes.length} items");

          bool isLastPage =
              (r.meta?.currentPage ?? 0) >= (r.meta?.lastPage ?? 0);
          if (isLastPage) {
            hasMoreData = false;
            log("🚫 First load is also last page");
          }

          emit(GetHomeQuizzesSuccessState());
        }

        currentPage = r.meta?.currentPage ?? 1;
        log("📄 Updated currentPage to: $currentPage");
      },
    );
  }

  void loadMoreQuizzes() {
    log(
      "🔃 loadMoreQuizzes called - hasMoreData: $hasMoreData, isLoadingMore: $isLoadingMore",
    );
    if (hasMoreData && !isLoadingMore) {
      int nextPage = currentPage + 1;
      log("📄 Loading page: $nextPage");
      getHomeQuizzes(page: nextPage, isLoadMore: true);
    } else {
      log(
        "⚠️ Skipping loadMore - hasMoreData: $hasMoreData, isLoadingMore: $isLoadingMore",
      );
    }
  }

  void refreshQuizzes() {
    log("🔄 Refreshing quizzes");
    getHomeQuizzes(page: 1, isLoadMore: false);
  }

  GetQuizEntities? getQuizEntities;
  GetQuizUsecase getQuizUsecase;
  bool quizLoader = false;

  Future<void> getQuiz({
    required int quizId,
    required BuildContext context,
  }) async {
    quizLoader = true;
    emit(GetQuizLoadingState());
    var res = await getQuizUsecase.call(
      parameter: GetQuizParameters(quizId: quizId),
    );
    res.fold(
      (l) {
        quizLoader = false;
        emit(GetQuizErrorState(errorMessage: l.message));
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        quizLoader = false;
        getQuizEntities = r;
        emit(GetQuizSuccessState());
      },
    );
  }

  void initControler(TickerProvider vsync) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(() {
        if (controller.indexIsChanging) {
          emit(ChangeControllerState());
        }
      });
  }

  List<GetAssignmentDetailsDatumModel> assignmentList = [];

  int userIndex = 0;

  PageController pageViewController = PageController(initialPage: 0);

  void onNextUserTapped() {
    if (userIndex < assignmentList.length - 1) {
      userIndex++;
      // fillUserId(assignmentList[userIndex].id ?? -1);
      // getSessionDetails(sessionId: 1);//TODO
      log("can increment");
    }
    log("can't increment");
    emit(IncrementUserIndexState());
  }

  void onPreviousUserTapped() {
    if (userIndex > 0) {
      userIndex--;
      // fillUserId(assignmentList[userIndex].id ?? -1);
      log("can decrement");
    }
    log("can't decrement");
    emit(DecrementUserIndexState());
  }

  int pageIndex = 0;

  void fillPageIndex(int value) {
    pageIndex = value;
    emit(ChangePageIndexState());
  }

  GetQuizUsersAnswersEntity? quizUsersAnswerEntity;
  GetQuizUsersAnswerUsecase getQuizUsersAnswerUsecase;
  bool getQuizUsersAnswerLoader = false;

  Future<void> getQuizUsersAnswer({required int quizId}) async {
    getQuizUsersAnswerLoader = true;
    emit(GetQuizUsersAnswerLoadingState());

    final result = await getQuizUsersAnswerUsecase.call(
      parameter: GetQuizUsersAnswerParameters(quizId: quizId),
    );

    result.fold(
      (failure) {
        getQuizUsersAnswerLoader = false;
        emit(GetQuizUsersAnswerErrorState(failure.message));
      },
      (data) {
        getQuizUsersAnswerLoader = false;
        quizUsersAnswerEntity = data;
        emit(GetQuizUsersAnswerSuccessState());
      },
    );
  }

  PageController pageController = PageController();
  int currentStudentIndex = 0;

  void changeCurrentStudentIndex(int val) {
    currentStudentIndex = val;
    emit(ChangeCurrentStudentIndexState());
  }

  @override
  Future<void> close() {
    currentStudentIndex = 0;
    return super.close();
  }
}
