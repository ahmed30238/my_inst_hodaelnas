// import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/get_student_assignment_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_user_session_entities.dart';
import 'package:eazifly/domain/entities/make_feedback_read_entities.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
import 'package:eazifly/domain/use_cases/get_my_students.dart';
import 'package:eazifly/domain/use_cases/get_student_assignment_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_feedback_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_quizzes_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_sessions_usecase.dart';
import 'package:eazifly/domain/use_cases/make_feedback_read_usecase.dart';
import 'package:eazifly/domain/use_cases/show_user_profile_usecase.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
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
import 'package:flutter_slidable/flutter_slidable.dart';

class StudentsCubit extends Cubit<StudentsState> {
  StudentsCubit(
      {required this.getMyStudentsUsecase,
      required this.showUserProfileUsecase,
      required this.getUserFeedbackUsecase,
      required this.getUserSessionUsecase,
      required this.getStudentAssignmentUsecase,
      required this.getUserQuizzesUsecase,
      required this.makeFeedbackReadUsecase})
      : super(StudentsInitial());
  static StudentsCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  List<bool> isReadNote = [];

  void initController(TickerProvider vsync) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(InitControllerState());
            //todo do something
          }
        },
      );
  }

  late SlidableController slidablecontroller;
  void initslidablecontroller(TickerProvider vsync) {
    slidablecontroller = SlidableController(vsync);
  }

  Future<void> openSlidable() async {
    await slidablecontroller.openTo(.3);
  }

  Future<void> closeSlidable() async {
    await slidablecontroller.close();
  }

  List<Widget> screens(BuildContext context) {
    List<Widget> screens = [
      StatsArea(
        chartData: chartData,
        gradientColors: gradientColors,
      ),
      TimeTable(
        separatorPadding: 8.h,
        model: StudentsCubit.get(context).getUserSessionsEntities,
      ),
      const ExamBodyWidget(),
      const DeliveriesBodyWidget(),
      const ReportBody(),
      const NotesBodyWidget(),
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
  bool isNextLect = false;

  void changeNextLect() {
    isNextLect = !isNextLect;
    emit(ChangeNextLectState());
  }

  // void changeIsReadNote(int index) {
  //   if (isReadNote[index] == false) {
  //     isReadNote[index] = true;
  //   }
  //   emit(ChangeIsReadNoteState());
  // }

  void initIsReadList() {
    final list = getUserFeedbackEntities?.data ?? [];
    isReadNote = list.map((e) => e.isRead ?? false).toList();
  }
  //! ################################ Api #############################

  MakeFeedbackReadEntities? makeFeedbackReadEntities;
  MakeFeedbackReadUsecase makeFeedbackReadUsecase;
  void makeFeedbackRead(int index) async {
    if (isReadNote[index] == false) {
      isReadNote[index] = true;
    }
    emit(MakeFeedBackReadLoadingState());
    final result = await makeFeedbackReadUsecase.call(
      parameter: MakeFeedbackReadParameters(
        feedbackId: getUserFeedbackEntities?.data?[index].id ?? -1,
      ),
    );
    result.fold(
      (l) {
        isReadNote[index] = false;
        emit(
          MakeFeedBackReadErrorState(errorMessage: l.message),
        );
      },
      (r) {
        makeFeedbackReadEntities = r;
        emit(MakeFeedBackReadSuccessState());
      },
    );
  }

  GetMyStudentsUsecase getMyStudentsUsecase;
  GetMyStudentsEntities? studentsEntities;
  void getMyStudents() async {
    emit(GetMyStudentsLoadingState());
    var res = await getMyStudentsUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        emit(GetMyStudentsErrorState(errorMessage: l.message));
      },
      (r) {
        emit(GetMyStudentsSuccessState());
        return studentsEntities = r;
      },
    );
  }

  ShowUserProfileUsecase showUserProfileUsecase;
  ShowUserProfileEntities? userProfileEntities;
  Future<void> getUserProfile({
    required int userId,
    required int programId,
  }) async {
    emit(GetUserProfileLoadingState());
    var res = await showUserProfileUsecase.call(
      parameter: UserProfileParameters(
        userId: userId,
        programId: programId,
      ),
    );
    res.fold(
      (l) {
        emit(GetUserProfileErrorState(errorMessage: l.message));
      },
      (r) {
        emit(GetUserProfileSuccessState());
        return userProfileEntities = r;
      },
    );
  }

  GetUserFeedbackUsecase getUserFeedbackUsecase;
  GetUserFeedbackEntities? getUserFeedbackEntities;
  Future<void> getUserFeedBack(int userId) async {
    emit(GetUserFeedbackLoadingState());
    var res = await getUserFeedbackUsecase.call(
      parameter: GetUserFeedbackParameters(
        userId: userId,
      ),
    );
    res.fold(
      (l) {
        emit(GetUserFeedbackErrorState(errorMessage: l.message));
      },
      (r) {
        getUserFeedbackEntities = r;
        initIsReadList();
        emit(GetUserFeedbackSuccesState());
      },
    );
  }

  GetUserSessionsUsecase getUserSessionUsecase;
  GetUserSessionEntities? getUserSessionsEntities;
  Future<void> getUserSessions(
      {required int programId, required int userId}) async {
    emit(GetUserFeedbackLoadingState());
    var res = await getUserSessionUsecase.call(
      parameter: GetUserSessionParameters(
        userId: userId,
        programId: programId,
      ),
    );
    res.fold(
      (l) {
        emit(GetUserSessionsErrorState(errorMessage: l.message));
      },
      (r) {
        getUserSessionsEntities = r;
        emit(GetUserSessionsSuccesState());
      },
    );
  }

  GetUserQuizzesUsecase getUserQuizzesUsecase;
  GetUserQuizzesEntities? getUserQuizzesEntities;
  Future<void> getUserQuizzes(
      {required int programId, required int userId}) async {
    emit(GetUserQuizzesLoadingState());
    var res = await getUserQuizzesUsecase.call(
      parameter: GetUserQuizzesParameters(
        userId: userId,
        programId: programId,
      ),
    );
    res.fold(
      (l) {
        emit(GetUserQuizzesErrorState(errorMessage: l.message));
      },
      (r) {
        getUserQuizzesEntities = r;
        emit(GetUserQuizzesSuccessState());
      },
    );
  }

  GetStudentAssignmentEntities? getStudentAssignmentEntities;
  GetStudentAssignmentUsecase getStudentAssignmentUsecase;
  Future<void> getStudentAssignment(
      {required int programId, required int userId}) async {
    emit(GetStudentAssignmentLoadingState());
    var res = await getStudentAssignmentUsecase.call(
      parameter: GetStudentAssignmentParameters(
        userId: userId,
        programId: programId,
      ),
    );
    res.fold(
      (l) {
        emit(GetStudentAssignmentErrorState(errorMessage: l.message));
      },
      (r) {
        getStudentAssignmentEntities = r;
        emit(GetStudentAssignmentSuccessState());
      },
    );
  }

  @override
  Future<void> close() {
    controller.dispose();
    slidablecontroller.dispose();
    return super.close();
  }

  bool isLoading = false;
  Future<void> fetchData({required int index}) async {
    isLoading = true;
    var student = studentsEntities?.data?[index].student;
    emit(FetchingDataState());

    await Future.wait([
      getUserProfile(
        userId: student?.id ?? 0,
        programId: studentsEntities?.data?[index].program?.id ?? 0,
      ),
      getUserFeedBack(
        student?.id ?? 0,
      ),
      getUserSessions(
        programId: studentsEntities?.data?[index].program?.id ?? 0,
        userId: student?.id ?? 0,
      ),
      getUserQuizzes(
        programId: studentsEntities?.data?[index].program?.id ?? 0,
        userId: student?.id ?? 0,
      ),
      getStudentAssignment(
        programId: studentsEntities?.data?[index].program?.id ?? 0,
        userId: student?.id ?? 0,
      ),
    ]);
    log("std ${student?.id ?? 0}");
    log("pro ${studentsEntities?.data?[index].program?.id ?? 0}");
    isLoading = false;
    emit(FetchingDataState());
  }
}
