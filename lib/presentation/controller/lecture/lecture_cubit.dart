import 'dart:convert';
import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:eazifly/domain/entities/get_student_assignment_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart';
import 'package:eazifly/domain/use_cases/get_session_details_usecase.dart';
import 'package:eazifly/domain/use_cases/post_cancel_session_entities.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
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
    required this.getSessionDetailsUsecase,
  }) : super(LectureInitial());
  static LectureCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  void initController(TickerProvider vsync) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(TabIndexState());
          }
        },
      );
  }

  List<Widget> tabsView(BuildContext context) {
    List<Widget> screens = [
      StatsArea(
        chartData: chartData,
        gradientColors: gradientColors,
      ),
      BlocProvider(
        create: (context) => HomePageCubit(
          getMySessionsUsecase: sl(),
          getProgramQuestionUsecase: sl(),
          updateFcmTokenUsecase: sl(),
          // postCancelSessionUsecase: sl(),
        )..getSessions(),
        child: TimeTable(
          // cubit: this,
          model: HomePageCubit.get(context).model!,
          separatorPadding: 8.h,
        ),
      ),
      ExamBodyWidget(
        model: GetUserQuizzesEntities(), // TODO
      ),
      DeliveriesBodyWidget(
        model: GetStudentAssignmentEntities(), // TODO
      ),
      const ReportBody(),
      NotesBodyWidget(
        isReadList: [],
        model: GetUserFeedbackEntities(),
        onTap: (s){},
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
}
