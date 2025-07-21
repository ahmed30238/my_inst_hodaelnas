import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/reports/post_report_tojson.dart';
import 'package:eazifly/domain/entities/get_report_questions_entities.dart';
import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';
import 'package:eazifly/domain/entities/post_sessoin_report_entities.dart';
import 'package:eazifly/domain/use_cases/get_report_questions_usecase.dart';
import 'package:eazifly/domain/use_cases/post_session_assignment_usecase.dart';
import 'package:eazifly/domain/use_cases/post_session_report_usecase.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LecturereportCubit extends Cubit<LecturereportState> {
  LecturereportCubit({
    required this.postSessionAssignmentUsecase,
    required this.getReportQuestionsUsecase,
    required this.postSessionReportUsecase,
  }) : super(LecturereportInitial());

  static LecturereportCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 0;
  GlobalKey<FormState> assignmentFormKey = GlobalKey<FormState>();
  TextEditingController assignmentDeadlineController = TextEditingController();
  TextEditingController assignmentAddressController = TextEditingController();
  TextEditingController assignmentTextController = TextEditingController();
  incrementStepperIndex({bool? noAssignment = false}) {
    if (stepperIndex < 3) {
      noAssignment! ? stepperIndex += 2 : stepperIndex += 1;
    }
    emit(IncrementStepperIndexState());
  }

  decrementStepperIndex(BuildContext context) {
    if (stepperIndex > 0) {
      stepperIndex--;
    } else {
      back(context);
    }
    emit(IncrementStepperIndexState());
  }

  double rate = 1;
  onUpdateRate(double value) {
    rate = value;
    print("Updated");
    emit(UpdateRateState());
  }

  bool addAssignment = false;
  onAddAssignment(bool value) {
    addAssignment = value;
    emit(ToggleAddAssignmentState());
  }
  //! ############# API #############

  PostSessionAssignmentUsecase postSessionAssignmentUsecase;
  PostSessionAssignmentEntities? postSessionAssignmentEntities;
  bool postSessionAssignmentLoader = false;
  Future<void> postSessionAssignment({required int sessionId}) async {
    if (assignmentFormKey.currentState!.validate()) {
      postSessionAssignmentLoader = true;
      emit(PostSessionAssignmentLoadingState());
      PostSessionAssignmentTojson data = PostSessionAssignmentTojson(
        deadline: assignmentDeadlineController.text,
        meetingSessionId: sessionId,
        textAr: assignmentTextController.text,
        textEn: assignmentTextController.text,
        titleAr: assignmentAddressController.text,
        titleEn: assignmentAddressController.text,
      );
      var res = await postSessionAssignmentUsecase.call(
          parameter: PostSessionAssignmentParameters(data: data));
      res.fold(
        (l) {
          postSessionAssignmentLoader = false;

          emit(PostSessionAssignmentErrorState(errorMessage: l.message));
        },
        (r) {
          postSessionAssignmentLoader = false;
          postSessionAssignmentEntities = r;
          emit(PostSessionAssignmentSuccessState());
          clearAssignmentFields();
          incrementStepperIndex();
        },
      );
    }
    postSessionAssignmentLoader = false;
  }

  GetReportQuestionsEntity? getReportQuestionsEntity;
  GetReportQuestionsUsecase getReportQuestionsUsecase;
  bool getReportQuestionsLoader = false;
  Future<void> getReportQuestion() async {
    getReportQuestionsLoader = true;
    emit(GetReportQuestionsLoadingState());
    var res = await getReportQuestionsUsecase.call(
      parameter: NoParameter(),
    );
    res.fold(
      (l) {
        getReportQuestionsLoader = false;
        log("left");
        emit(GetReportQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        getReportQuestionsEntity = r;
        log("right");
        log("from cubit ${r.data?.length}");
        getReportQuestionsLoader = false;
        emit(GetReportQuestionsSuccessState());
      },
    );
  }

  List<TextEditingController> noteController = [];

  PostSessionReportEntity? postSessionReportEntity;
  PosSessionReportUsecase postSessionReportUsecase;
  bool postSessionReportLoader = false;
  Future<void> postSessionReport({
    required int sessionId,
    required int programId,
    required int userId,
    required BuildContext context,
  }) async {
    // LoginDataModel dataModel =
    if (getReportQuestionsEntity?.data?.isEmpty == true) {
      delightfulToast(message: "تعذر ", context: context);
      return;
    }
    postSessionReportLoader = true;
    emit(PostSessionReportLoadingState());
    final result = await postSessionReportUsecase.call(
      parameter: PostSessionReportParameters(
        data: ReportDataToJson(
          meetingSessionId: sessionId,
          programId: programId,
          reportForType: "user",
          reportMakerType: "instructor",
          reportQuestion: (getReportQuestionsEntity?.data ?? [])
              .map(
                (e) => ReportQuestion(
                  reportQuestionId: e.id ?? 0,
                  answer: 10,
                  note: "no note",
                ),
              )
              .toList(),
          clientId: null,
          instructorId: loginData?.id ?? -1,
          userId: userId,
        ),
      ),
    );
    result.fold(
      (l) {},
      (r) {
        postSessionReportLoader = false;
        postSessionReportEntity = r;
        // postAssignmentOptionModalSheet(
        //   context,
        //   this,
        // );
        emit(PostSessionReportSucessState());
      },
    );
  }

  // List<Widget> bodiesList = [
  //    ReportFormBody(

  //    ),
  //   const LectureAssignment(),
  //   const StudentEvaluation(),
  // ];
  clearAssignmentFields() {
    assignmentAddressController.clear();
    assignmentDeadlineController.clear();
    assignmentTextController.clear();
  }

  @override
  Future<void> close() {
    assignmentAddressController.dispose();
    assignmentDeadlineController.dispose();
    assignmentTextController.dispose();
    return super.close();
  }
}
