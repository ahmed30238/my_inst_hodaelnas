import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/reports/get_report_questions_model.dart';
import 'package:eazifly/data/models/sessions/reports/post_report_tojson.dart';
import 'package:eazifly/domain/entities/get_report_questions_entities.dart';
import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';
import 'package:eazifly/domain/entities/post_sessoin_report_entities.dart';
import 'package:eazifly/domain/use_cases/get_report_questions_usecase.dart';
import 'package:eazifly/domain/use_cases/post_session_assignment_usecase.dart';
import 'package:eazifly/domain/use_cases/post_session_report_usecase.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../lecture/lecture_cubit.dart';

class LectureReportCubit extends Cubit<LecturereportState> {
  LectureReportCubit({
    required this.postSessionAssignmentUsecase,
    required this.getReportQuestionsUsecase,
    required this.postSessionReportUsecase,
  }) : super(LecturereportInitial());

  static LectureReportCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 0;
  GlobalKey<FormState> assignmentFormKey = GlobalKey<FormState>();
  TextEditingController assignmentDeadlineController = TextEditingController();
  TextEditingController assignmentAddressController = TextEditingController();
  TextEditingController assignmentTextController = TextEditingController();
  bool noAssignment = false;

  iWillNotAddAssignment() {
    noAssignment = true;
  }

  incrementStepperIndex() {
    if (stepperIndex < 3) {
      noAssignment ? stepperIndex += 2 : stepperIndex += 1;
    }
    emit(IncrementStepperIndexState());
  }

  decrementStepperIndex(BuildContext context) {
    if (stepperIndex > 0) {
      log("$noAssignment");
      if (noAssignment) {
        stepperIndex -= 2;
        noAssignment = false;
      } else {
        stepperIndex--;
      }
    } else {
      back(context);
    }
    emit(IncrementStepperIndexState());
  }

  double rate = 1;

  onUpdateRate(double value) {
    rate = value;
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

  Future<void> postSessionAssignment({
    required int sessionId,
    required BuildContext context,
  }) async {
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
        parameter: PostSessionAssignmentParameters(data: data),
      );
      res.fold(
        (l) {
          postSessionAssignmentLoader = false;

          emit(PostSessionAssignmentErrorState(errorMessage: l.message));
        },
        (r) {
          postSessionAssignmentLoader = false;
          postSessionAssignmentEntities = r;
          delightfulToast(message: "تم رفع التسليم بنجاح", context: context);
          emit(PostSessionAssignmentSuccessState());
          clearAssignmentFields();
        },
      );
    postSessionAssignmentLoader = false;
  }

  List<TextEditingController> answerController = [];
  List<TextEditingController> numberController = [];
  List<TextEditingController> noteController = [];
  Map<int, int> dropdownAnswers = {};

  void fillAnswerController() {
    int textQuestionsCount =
        getReportQuestionsEntity?.data
            ?.where((element) => element.type == "text")
            .length ??
        0;
    int numberQuestionsCount =
        getReportQuestionsEntity?.data
            ?.where((element) => element.type == "number")
            .length ??
        0;

    if (answerController.length != textQuestionsCount) {
      for (var controller in answerController) {
        controller.dispose();
      }

      answerController = List.generate(
        textQuestionsCount,
        (index) => TextEditingController(),
      );
    }
    if (numberController.length != numberQuestionsCount) {
      for (var controller in numberController) {
        controller.dispose();
      }
    }
    numberController = List.generate(
      numberQuestionsCount,
      (index) => TextEditingController(),
    );
  }

  void fillNoteController() {
    int totalQuestionsCount = getReportQuestionsEntity?.data?.length ?? 0;

    if (noteController.length != totalQuestionsCount) {
      for (var controller in noteController) {
        controller.dispose();
      }

      noteController = List.generate(
        totalQuestionsCount,
        (index) => TextEditingController(),
      );
    }
  }

  // دالة لحفظ إجابة الـ dropdown
  void setDropdownAnswer(int questionId, int answerId) {
    dropdownAnswers[questionId] = answerId;
    emit(UpdateDropdownAnswerState());
  }

  Future<void> postSessionReport({
    required int sessionId,
    required int programId,
    required int userId,
    required BuildContext context,
  }) async {
    postSessionReportLoader = true;
    emit(PostSessionReportLoadingState());

    Map<int, String> textAnswers = {};
    Map<int, String> numberAnswers = {};
    int textControllerIndex = 0;
    int numberControllerIndex = 0;

    for (ReportQuestionModel question in getReportQuestionsEntity?.data ?? []) {
      if (question.type == "text") {
        textAnswers[question.id ?? 0] =
            answerController[textControllerIndex].text;
        textControllerIndex++;
      } else if (question.type == "number") {
        numberAnswers[question.id ?? 0] =
            numberController[numberControllerIndex].text;
        numberControllerIndex++;
      }
    }

    final result = await postSessionReportUsecase.call(
      parameter: PostSessionReportParameters(
        data: ReportDataToJson(
          meetingSessionId: sessionId,
          programId: programId,
          reportForType: "user",
          reportMakerType: "instructor",
          reportQuestion: (getReportQuestionsEntity?.data ?? [])
              .asMap()
              .entries
              .map((entry) {
                int questionIndex = entry.key;
                ReportQuestionModel question = entry.value;

                String? answer;
                int? reportQuestionAnswerId;
                String note = noteController[questionIndex].text;

                if (question.type == "text") {
                  answer = textAnswers[question.id] ?? "";
                  reportQuestionAnswerId = null;
                } else if (question.type == "number") {
                  answer = numberAnswers[question.id] ?? "";
                  reportQuestionAnswerId = null;
                } else {
                  answer = null;
                  reportQuestionAnswerId = dropdownAnswers[question.id];
                }

                return ReportQuestion(
                  reportQuestionId: question.id ?? 0,
                  answer: answer,
                  reportQuestionAnswerId: reportQuestionAnswerId,
                  note: note,
                );
              })
              .toList(),
          clientId: null,
          instructorId: loginData?.id ?? -1,
          userId: userId,
        ),
      ),
    );

    result.fold(
      (l) {
        postSessionReportLoader = false;
        emit(PostSessionReportErrorState(errorMessage: l.message));
      },
      (r) async {
        postSessionReportLoader = false;
        postSessionReportEntity = r;

        if (r.status == 403) {
          delightfulToast(message: "${r.message}", context: context);
          emit(PostSessionReportSucessState());
          return;
        }
        final homeCubit = context.read<HomePageCubit>();
        final lectureCubit = context.read<LectureCubit>();

        // تغيير حالة الجلسة
        await context
            .read<HomePageCubit>()
            .changeSessionStatus(
              sessionId: sessionId,
              status: LectureStatesEnum.finished.requestValue,
            )
            .then((value) {
              lectureCubit.getSessionDetails(sessionId: sessionId);
              homeCubit.getSessions();
            });

        delightfulToast(message: "تم رفع التقرير بنجاح", context: context);

        emit(PostSessionReportSucessState());
      },
    );
  }

  void clearReportData() {
    for (var controller in answerController) {
      controller.dispose();
    }
    for (var controller in numberController) {
      controller.dispose();
    }
    answerController.clear();
    numberController.clear();
    dropdownAnswers.clear();
  }

  GetReportQuestionsEntity? getReportQuestionsEntity;
  GetReportQuestionsUsecase getReportQuestionsUsecase;
  bool getReportQuestionsLoader = false;

  Future<void> getReportQuestion() async {
    getReportQuestionsLoader = true;
    emit(GetReportQuestionsLoadingState());
    var res = await getReportQuestionsUsecase.call(parameter: NoParameter());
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

  PostSessionReportEntity? postSessionReportEntity;
  PosSessionReportUsecase postSessionReportUsecase;
  bool postSessionReportLoader = false;

  GlobalKey<FormState> reportFormKey = GlobalKey<FormState>();

  clearAssignmentFields() {
    assignmentAddressController.clear();
    assignmentDeadlineController.clear();
    assignmentTextController.clear();
  }

  @override
  Future<void> close() {
    clearReportData();
    assignmentAddressController.dispose();
    assignmentDeadlineController.dispose();
    assignmentTextController.dispose();
    return super.close();
  }
}
