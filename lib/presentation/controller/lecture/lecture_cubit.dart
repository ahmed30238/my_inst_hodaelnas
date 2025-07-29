import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/details/get_session_details_model.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_program_quizzes_using_program_id_entities.dart';
import 'package:eazifly/domain/entities/get_session_assignment_entities.dart';
import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:eazifly/domain/entities/get_session_reports_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_assignmets_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_details_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_reports_usecase.dart';
import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_feedback_usecase.dart';
import 'package:eazifly/domain/use_cases/post_cancel_session_entities.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/deliveries_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/report_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureCubit extends Cubit<LectureState> {
  LectureCubit({
    required this.getCancelSessionReasonUsecase,
    required this.postCancelSessionUsecase,
    required this.getSessionReportsUsecase,
    required this.getSessionDetailsUsecase,
    required this.getSessionAssignmentUsecase,
    required this.getSessionsUsingProgramIdUsecase,
    required this.getProgramQuizzesUsingProgramIdUsecase,
    required this.getUserFeedbackUsecase,
  }) : super(LectureInitial());

  static LectureCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  int userId = -1;
  void fillUserId(int val) {
    userId = val;
  }

  void initController({
    required TickerProvider vsync,
    required int sessionId,
    required int programId,
    BuildContext? context,
  }) {
    if (context != null) {}

    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(TabIndexState());
          }
          switch (controller.index) {
            case 0:
              // تاب الإحصائيات - البيانات متوفرة بالفعل
              break;
            case 1:
              getSessionsUsingProgramId(programId: programId);
              break;
            case 2:
              // تاب الامتحانات - استدعاء getUserQuizzes من StudentsCubit
              getQuizzesUsingProgramId(programId: programId);
              break;
            case 3:
              // تاب التسليمات
              getSessionAssignments(sessionId: sessionId);
              break;
            case 4:
              // تاب التقارير
              getSessionReports(sessionId: sessionId);
              break;
            case 5:
              // تاب الملاحظات - استدعاء getUserFeedBack من StudentsCubit
              getUserFeedBack(
                  getSessionDetailsEntities?.data?.users?[userIndex].id ?? 0);
              break;
            default:
          }
        },
      );
  }

  List<bool> isReadNote = [];

  void initIsReadList() {
    final list = getUserFeedbackEntities?.data ?? [];
    isReadNote = list.map((e) => e.isRead ?? false).toList();
  }

  bool getFeedbackLoader = false;
  final GetUserFeedbackUsecase getUserFeedbackUsecase;
  GetUserFeedbackEntities? getUserFeedbackEntities;

  Future<void> getUserFeedBack(int userId) async {
    getFeedbackLoader = true;
    emit(GetUserFeedbackLoadingState());
    final res = await getUserFeedbackUsecase.call(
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
        initIsReadList();
        emit(GetUserFeedbackSuccesState());
      },
    );
  }

  List<Widget> tabsView(BuildContext context) {
    // var studentsCubit = StudentsCubit.get(context);
    var title = getSessionReportsEntity?.data
            ?.map(
              (e) =>
                  "تقرير للطالب ${e.reportForName} من المعلم ${e.reportMakerName}",
            )
            .toList() ??
        [];

    var date = getSessionReportsEntity?.data
            ?.map((e) =>
                formatDate(e.createdAt ?? DateTime.now()).substring(0, 10))
            .toList() ??
        [];
    List<Widget> screens = [
      StatsArea(
        chartData: chartData,
        gradientColors: gradientColors,
      ),
      TimeTable(
        model: getSessionsUsingProgramIdEntities ?? GetMySessionsEntity(),
        separatorPadding: 8.h,
      ),
      ExamBodyWidget(
        listLength: getProgramQuizzesUsingProgramIdEntities?.data?.length ?? 0,
        state: (getProgramQuizzesUsingProgramIdEntities?.data
                ?.map((e) => e.level ?? "اسم الامتحان")
                .toList() ??
            []),
        subTitle: (getProgramQuizzesUsingProgramIdEntities?.data
                ?.map((e) => formatDateTime(e.deadline ?? DateTime.now()))
                .toList() ??
            []),
        title: (getProgramQuizzesUsingProgramIdEntities?.data
                ?.map((e) => e.title ?? "not yet")
                .toList() ??
            []),

        // model: getProgramQuizzesUsingProgramIdEntities!
      ),
      DeliveriesBodyWidget(
        listLength: getSessionAssignmentsEntities?.data?.length ?? 0,
        title: getSessionAssignmentsEntities?.data
                ?.map((e) => e.title?.toString() ?? "بدون عنوان")
                .toList() ??
            [],
        subTitle: getSessionAssignmentsEntities?.data
                ?.map((e) => e.text?.toString() ?? "بدون وصف")
                .toList() ??
            [],
        hasNote:
            getSessionAssignmentsEntities?.data?.map((e) => false).toList() ??
                [],
      ),
      ReportBody(
        date: date,
        description: date,
        title: title,
        length: getSessionReportsEntity?.data?.length ?? 0,
      ),
      NotesBodyWidget(
        date: (getUserFeedbackEntities?.data
                ?.map(
                  (e) => formatDate(e.date ?? DateTime.now()).substring(0, 11),
                )
                .toList() ??
            []),
        feedback: (getUserFeedbackEntities?.data
                ?.map((e) => e.feedback ?? "")
                .toList() ??
            []),
        instructor: (getUserFeedbackEntities?.data
                ?.map((e) => e.instructor ?? "")
                .toList() ??
            []),
        listLength: getUserFeedbackEntities?.data?.length ?? 0,
        isReadList: isReadNote,
        onTap: (index) => makeFeedbackRead(index),
      ),
    ];
    return screens;
  }

  void makeFeedbackRead(int index) async {
    // if (isReadNote[index]) return;

    // isReadNote[index] = true;
    // makeFeedbackReadLoader = true;
    // emit(MakeFeedBackReadLoadingState());

    // final result = await makeFeedbackReadUsecase.call(
    //   parameter: MakeFeedbackReadParameters(
    //     feedbackId: getUserFeedbackEntities?.data?[index].id ?? -1,
    //   ),
    // );

    // result.fold(
    //   (l) {
    //     isReadNote[index] = false;
    //     emit(MakeFeedBackReadErrorState(errorMessage: l.message));
    //   },
    //   (r) {
    //     makeFeedbackReadEntities = r;
    //     emit(MakeFeedBackReadSuccessState());
    //   },
    // );
    // makeFeedbackReadLoader = false;
  }

  var tabs = [
    "الإحصائيات",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];
  GetMySessionsEntity? getSessionsUsingProgramIdEntities;
  GetSessionsUsingProgramIdUsecase getSessionsUsingProgramIdUsecase;
  bool getSessionsUsingProgramIdLoader = false;
  Future<void> getSessionsUsingProgramId({required int programId}) async {
    getSessionsUsingProgramIdLoader = true;
    emit(GetSessionUsingProgramIdLoadingState());
    var res = await getSessionsUsingProgramIdUsecase.call(
      parameter: GetSessionsUsingProgramIdParameters(
        programId: programId,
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

  GetProgramQuizzesUsingProgramIdEntities?
      getProgramQuizzesUsingProgramIdEntities;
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
            GetProgramQuizzesUsingProgramIdErrorState(errorMessage: l.message));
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
  void getCancelSessionReason() async {
    emit(GetProgramQuestionsLoadingState());
    var res =
        await getCancelSessionReasonUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        emit(GetProgramQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        getCancelSessionReasonEntities = r;
        emit(GetProgramQuestionsSuccessState());
      },
    );
  }

  GetSessionDetailsEntities? getSessionDetailsEntities;
  GetSessionDetailsUsecase getSessionDetailsUsecase;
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
    var res = await getSessionDetailsUsecase.call(
        parameter: GetSessionDetailsParameters(sessionId));
    res.fold(
      (l) {
        getSessionDetailsLoading = false;
        log("left");
        emit(GetSessionDetailsErrorState(errorMessage: l.message));
      },
      (r) {
        getSessionDetailsEntities = r;
        usersList.addAll(r.data?.users ?? []);
        log("name is ${usersList.first.userName} length is ${usersList.length}");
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
          message: "يجب اختيار سبب الغاء المحاضرة", context: context);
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
        parameter: PostCancelSessionParameters(data: data));
    res.fold(
      (l) {
        log("cancel session error");
        cancelReasonIndex = -1;
        delightfulToast(
          message: "فشل ارسال الطلب برجاء المحاولة في وقت لاحق",
          context: context,
        );
        postCancelSessionLoader = false;
        emit(GetProgramQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        postCancelSessionEntities = r;
        postCancelSessionLoader = false;
        cancelReasonIndex = -1;
        emit(GetProgramQuestionsSuccessState());
        delightfulToast(message: "تم ارسال الطلب بنجاح", context: context);
      },
    );
  }

  GetSessionAssignmentsEntities? getSessionAssignmentsEntities;
  GetSessionAssignmetsUsecase getSessionAssignmentUsecase;
  bool getSessionAssignmentsLoader = false;
  Future<void> getSessionAssignments({required int sessionId}) async {
    getSessionAssignmentsLoader = true;
    emit(GetSessionAssignmentsLoadingState());
    var res = await getSessionAssignmentUsecase.call(
        parameter: GetSessionAssignmentsParameters(sessionId: sessionId));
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

  GetSessionReportsEntity? getSessionReportsEntity;
  GetSessionReportsUsecase getSessionReportsUsecase;
  bool getSessionReportsLoader = false;
  Future<void> getSessionReports({required int sessionId}) async {
    getSessionReportsLoader = true;
    emit(GetSessionReportsLoadingState());
    var res = await getSessionReportsUsecase.call(
      parameter: GetSessionReportsParameters(
        sessionId: sessionId,
      ),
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
}
