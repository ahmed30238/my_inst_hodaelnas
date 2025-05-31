import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/domain/entities/get_assignment_details_entities.dart';
import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_quiz_entities.dart';
import 'package:eazifly/domain/entities/get_user_assignment_entities.dart';
import 'package:eazifly/domain/use_cases/get_assignment_details_usecase.dart';
import 'package:eazifly/domain/use_cases/get_home_quizzes_usecase.dart';
import 'package:eazifly/domain/use_cases/get_quiz_usecase.dart';
import 'package:eazifly/domain/use_cases/get_user_assignment_usecase.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/tests.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TestsAndDeliveryCubit extends Cubit<TestsAndDeliveryState> {
  TestsAndDeliveryCubit({
    required this.getUserAssignmentUsecase,
    required this.getHomeQuizzesUsecase,
    required this.getAssignmentDetailsUsecase,
    required this.getQuizUsecase,
  }) : super(TestsAndDeliveryInitial());
  static TestsAndDeliveryCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  final tabs = [
    "الاختبارات",
    'التسليمات',
  ];
  int tapbarIndex = 0;
  void changeTapbarIndex(index) {
    tapbarIndex = index;
    emit(ChangeTapBarIndexState());
  }

  List<Widget> body = [
    const TestScreen(),
    const DeliveryScreen(),
  ];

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
  void getAssignemtDetails(
      {required int index, required BuildContext context}) async {
    getAssignmentsDetailsLoader = true;
    emit(GetUserAssignmentLoadingState());
    var res = await getAssignmentDetailsUsecase.call(
        parameter: GetAssignmentDetailsParameters(
      assignmentId: getUserAssignmentEntities!.data?[index].id ?? 0,
    ));
    res.fold(
      (l) {
        getAssignmentsDetailsLoader = false;
        emit(GetUserAssignmentErrorState(errorMessage: l.message));
      },
      (r) {
        getAssignmentDetailsEntities = r;
        getAssignmentsDetailsLoader = false;
        Navigator.pushNamed(
          arguments: this,
          context,
          RoutePaths.homeworkEvaluationPath,
        );
        emit(GetUserAssignmentSuccessState());
      },
    );
  }

  GetHomeQuizzesEntities? getHomeQuizzesEntities;
  GetHomeQuizzesUsecase getHomeQuizzesUsecase;
  bool getQuizzesLoader = false;
  void getHomeQuizzes() async {
    getQuizzesLoader = true;
    emit(GetHomeQuizzesLoadingState());
    var res = await getHomeQuizzesUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        getQuizzesLoader = false;
        emit(GetHomeQuizzesErrorState(errorMessage: l.message));
      },
      (r) {
        getQuizzesLoader = false;
        getHomeQuizzesEntities = r;
        emit(GetHomeQuizzesSuccessState());
      },
    );
  }

  GetQuizEntities? getQuizEntities;
  GetQuizUsecase getQuizUsecase;
  bool quizLoader = false;
  Future<void> getQuiz({required int quizId}) async {
    quizLoader = true;
    emit(GetQuizLoadingState());
    var res = await getQuizUsecase.call(
      parameter: GetQuizParameters(quizId: quizId),
    );
    res.fold(
      (l) {
        quizLoader = false;
        emit(GetQuizErrorState(errorMessage: l.message));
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
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(ChangeControllerState());
          }
        },
      );
  }
}
