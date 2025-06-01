import 'dart:convert';
import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_program_quizzes_using_program_id_entities.dart';
import 'package:eazifly/domain/entities/get_session_assignment_entities.dart';
import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:eazifly/domain/entities/get_session_reports_entities.dart';
import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_assignmets_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_details_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_reports_usecase.dart';
import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
import 'package:eazifly/domain/use_cases/post_cancel_session_entities.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/deliveries_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/report_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';

class LectureCubit extends Cubit<LectureState> {
  LectureCubit({
    required this.getCancelSessionReasonUsecase,
    required this.postCancelSessionUsecase,
    required this.getSessionReportsUsecase,
    required this.getSessionDetailsUsecase,
    required this.getSessionAssignmentUsecase,
    required this.getSessionsUsingProgramIdUsecase,
    required this.getProgramQuizzesUsingProgramIdUsecase,
  }) : super(LectureInitial());

  static LectureCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  late BuildContext _context;

  void initController({
    required TickerProvider vsync,
    required int sessionId,
    required int programId,
    BuildContext? context,
  }) {
    if (context != null) {
      _context = context;
    }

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
              _loadNotesData();
              break;
            default:
          }
        },
      );
  }

  // ميثود مساعدة لتحميل بيانات الملاحظات
  void _loadNotesData() async {
    try {
      var studentsCubit = StudentsCubit.get(_context);
      await studentsCubit
          .getUserFeedBack(getSessionDetailsEntities?.data?.users?[0].id ?? 0); // TODO
      // var model = getSessionDetailsEntities?.data;
      // if (model != null && model.users != null && model.users!.isNotEmpty) {

      // }
    } catch (e) {
      log('Error loading notes data: $e');
    }
  }

  List<Widget> tabsView(BuildContext context) {
    var studentsCubit = StudentsCubit.get(context);
    List<Widget> screens = [
      StatsArea(
        chartData: chartData,
        gradientColors: gradientColors,
      ),
      TimeTable(
        model: getSessionsUsingProgramIdEntities ?? GetMySessionsEntities(),
        separatorPadding: 8.h,
      ),
      ExamBodyWidget(
        listLength: getProgramQuizzesUsingProgramIdEntities?.data?.length ?? 0,
        state: (getProgramQuizzesUsingProgramIdEntities?.data
                ?.map((e) => e.level ?? "اسم الامتحان")
                .toList() ??
            []),
        subTitle: (getProgramQuizzesUsingProgramIdEntities?.data
                ?.map((e) => formatDateTime(e.deadline?? DateTime.now()))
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
        date: getSessionReportsEntity?.data?.map((e) => "${e.note}").toList() ??
            [],
        description:
            getSessionReportsEntity?.data?.map((e) => "${e.note}").toList() ??
                [],
        title: getSessionReportsEntity?.data
                ?.map((e) => "${e.reportQuestion}")
                .toList() ??
            [],
        length: getSessionReportsEntity?.data?.length ?? 0,
      ),
      NotesBodyWidget(
        date: (studentsCubit.getUserFeedbackEntities?.data
                ?.map(
                  (e) => formatDate(e.date ?? DateTime.now()).substring(0, 11),
                )
                .toList() ??
            []),
        feedback: (studentsCubit.getUserFeedbackEntities?.data
                ?.map((e) => e.feedback ?? "")
                .toList() ??
            []),
        instructor: (studentsCubit.getUserFeedbackEntities?.data
                ?.map((e) => e.instructor ?? "")
                .toList() ??
            []),
        listLength: studentsCubit.getUserFeedbackEntities?.data?.length ?? 0,
        isReadList: studentsCubit.isReadNote,
        onTap: (index) => studentsCubit.makeFeedbackRead(index),
      ),
    ];
    return screens;
  }

  var tabs = [
    "الإحصائيات",
    "المواعيد",
    "الإمتحانات",
    "التسليمات",
    "التقارير",
    "ملاحظات",
  ];
  GetMySessionsEntities? getSessionsUsingProgramIdEntities;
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

  int cancelReasonIndex = 0;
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
  Future<void> getSessionDetails({required int sessionId}) async {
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
        log("right");
        getSessionDetailsLoading = false;
        emit(GetSessionDetailsSuccessState());
      },
    );
  }

  PostCancelSessionEntities? postCancelSessionEntities;
  PostCancelSessionUsecase postCancelSessionUsecase;
  postCancelSession() async {
    var loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );
    PostCancelSessionToJson data = PostCancelSessionToJson(
      instructorId: loginData.id ?? -1,
      meetingSessionId: 1,
      reasonId:
          getCancelSessionReasonEntities?.data?[cancelReasonIndex].id ?? -1,
    );
    emit(GetProgramQuestionsLoadingState());
    var res = await postCancelSessionUsecase.call(
        parameter: PostCancelSessionParameters(data: data));
    res.fold(
      (l) {
        log("cancel session error");
        emit(GetProgramQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        postCancelSessionEntities = r;
        log("cancel session success");
        emit(GetProgramQuestionsSuccessState());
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
