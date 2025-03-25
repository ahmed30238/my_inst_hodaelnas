// import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
import 'package:eazifly/domain/use_cases/get_my_students.dart';
import 'package:eazifly/domain/use_cases/get_user_feedback_usecase.dart';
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
  StudentsCubit({
    required this.getMyStudentsUsecase,
    required this.showUserProfileUsecase,
    required this.getUserFeedbackUsecase,
  }) : super(StudentsInitial());
  static StudentsCubit get(context) => BlocProvider.of(context);
  late TabController controller;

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

  updateAppBar() {
    emit(Update());
  }

  List<Widget> screens = [
    StatsArea(
      chartData: chartData,
      gradientColors: gradientColors,
    ),
    TimeTable(
      separatorPadding: 8.h,
    ),
    const ExamBodyWidget(),
    const DeliveriesBodyWidget(),
    const ReportBody(),
    const NotesBodyWidget(),
  ];
  late SlidableController slidablecontroller;
  void initslidablecontroller(TickerProvider vsync) {
    slidablecontroller = SlidableController(vsync);
  }

  Future<void> openSlidable() async {
    await slidablecontroller.openTo(.2);
  }

  Future<void> closeSlidable() async {
    await slidablecontroller.close();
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

  //! ################################ Api #############################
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
  void getUserProfile({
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
  getUserFeedBack(int userId) async {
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
        emit(GetUserFeedbackSuccesState());
        return getUserFeedbackEntities = r;
      },
    );
  }

  @override
  Future<void> close() {
    controller.dispose();
    slidablecontroller.dispose();
    return super.close();
  }
}
