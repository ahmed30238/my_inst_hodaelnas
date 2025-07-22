import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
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
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/report_form_body.dart';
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

  List<TextEditingController> answerController = [];
  List<TextEditingController> noteController = [];
  Map<int, int> dropdownAnswers = {}; // لحفظ إجابات الـ dropdown questions

  void fillAnswerController() {
    int textQuestionsCount = getReportQuestionsEntity?.data
            ?.where((element) => element.type == "text")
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
    if (!reporFormKey.currentState!.validate()) {
      return;
    }

    postSessionReportLoader = true;
    emit(PostSessionReportLoadingState());

    // إنشاء map للأسئلة النصية
    Map<int, String> textAnswers = {};
    int textControllerIndex = 0;

    for (ReportQuestionModel question in getReportQuestionsEntity?.data ?? []) {
      if (question.type == "text") {
        textAnswers[question.id ?? 0] =
            answerController[textControllerIndex].text;
        textControllerIndex++;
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
            String note =
                noteController[questionIndex].text; // النوت متاحة لكل الأسئلة

            if (question.type == "text") {
              // للأسئلة النصية: ابعت answer ومتبعتش reportQuestionAnswerId
              answer = textAnswers[question.id] ?? "";
              reportQuestionAnswerId = null;
            } else {
              // لأسئلة الاختيار المتعدد: ابعت reportQuestionAnswerId ومتبعتش answer
              answer = null;
              reportQuestionAnswerId = dropdownAnswers[question.id];
            }

            return ReportQuestion(
              reportQuestionId: question.id ?? 0,
              answer: answer,
              reportQuestionAnswerId: reportQuestionAnswerId,
              note: note,
            );
          }).toList(),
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
        await context
            .read<HomePageCubit>()
            .changeSessionStatus(sessionId: sessionId, status: "finished");
        if (r.status == 403) {
          delightfulToast(message: "${r.message}", context: context);
        }
        postAssignmentOptionModalSheet(context, this);
        emit(PostSessionReportSucessState());
      },
    );
  }

  // List<TextEditingController> answerController = [];
  // List<TextEditingController> noteController = [];
  // Map<int, int> dropdownAnswers = {}; // لحفظ إجابات الـ dropdown questions

  // void fillAnswerController() {
  //   int textQuestionsCount = getReportQuestionsEntity?.data
  //           ?.where((element) => element.type == "text")
  //           .length ??
  //       0;

  //   if (answerController.length != textQuestionsCount) {
  //     for (var controller in answerController) {
  //       controller.dispose();
  //     }

  //     answerController = List.generate(
  //       textQuestionsCount,
  //       (index) => TextEditingController(),
  //     );
  //   }
  // }

  // دالة لحفظ إجابة الـ dropdown
  // void setDropdownAnswer(int questionId, int answerId) {
  //   dropdownAnswers[questionId] = answerId;
  //   emit(
  //       UpdateDropdownAnswerState()); // أضف الstate دا في lecturereport_state.dart
  // }

  // Future<void> postSessionReport({
  //   required int sessionId,
  //   required int programId,
  //   required int userId,
  //   required BuildContext context,
  // }) async {
  //   if (!reporFormKey.currentState!.validate()) {
  //     return;
  //   }

  //   postSessionReportLoader = true;
  //   emit(PostSessionReportLoadingState());

  //   Map<int, String> textAnswers = {};
  //   int textControllerIndex = 0;

  //   for (ReportQuestionModel question in getReportQuestionsEntity?.data ?? []) {
  //     if (question.type == "text") {
  //       textAnswers[question.id ?? 0] =
  //           answerController[textControllerIndex].text;
  //       textControllerIndex++;
  //     }
  //   }

  //   final result = await postSessionReportUsecase.call(
  //     parameter: PostSessionReportParameters(
  //       data: ReportDataToJson(
  //         meetingSessionId: sessionId,
  //         programId: programId,
  //         reportForType: "user",
  //         reportMakerType: "instructor",
  //         reportQuestion: (getReportQuestionsEntity?.data ?? []).map((e) {
  //           String note = "";
  //           String answer = "0";

  //           if (e.type == "text") {
  //             note = textAnswers[e.id] ?? "";
  //             answer = "10"; // للنصوص
  //           } else {
  //             // للـ dropdown questions

  //             answer = "";
  //             note = "";
  //           }

  //           return ReportQuestion(
  //             reportQuestionId: e.id ?? 0,
  //             answer: answer,
  //             reportQuestionAnswerId: dropdownAnswers[e.id],
  //             note: note,
  //           );
  //         }).toList(),
  //         clientId: null,
  //         instructorId: loginData?.id ?? -1,
  //         userId: userId,
  //       ),
  //     ),
  //   );

  //   result.fold(
  //     (l) {
  //       postSessionReportLoader = false;
  //       emit(PostSessionReportErrorState(errorMessage: l.message));
  //     },
  //     (r) async {
  //       postSessionReportLoader = false;
  //       postSessionReportEntity = r;
  //       await context
  //           .read<HomePageCubit>()
  //           .changeSessionStatus(sessionId: sessionId, status: "finished");
  //       if (r.status == 403) {
  //         delightfulToast(message: "${r.message}", context: context);
  //       }
  //       postAssignmentOptionModalSheet(context, this);
  //       emit(PostSessionReportSucessState());
  //     },
  //   );
  // }

  // تنضيف البيانات
  void clearReportData() {
    for (var controller in answerController) {
      controller.dispose();
    }
    answerController.clear();
    dropdownAnswers.clear();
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
// في lecturereport_cubit.dart
// استبدل الfunctions دي:

  // List<TextEditingController> noteController = [];

  // void fillNoteController() {
  //   // لو الليست فاضية أو العدد اتغير، اعمل controllers جديدة
  //   int textQuestionsCount = getReportQuestionsEntity?.data
  //           ?.where((element) => element.type == "text")
  //           .length ??
  //       0;

  //   if (noteController.length != textQuestionsCount) {
  //     // تنضيف الcontrollers القديمة
  //     for (var controller in noteController) {
  //       controller.dispose();
  //     }

  //     // إنشاء controllers جديدة
  //     noteController = List.generate(
  //       textQuestionsCount,
  //       (index) => TextEditingController(),
  //     );
  //   }
  // }

  // Future<void> postSessionReport({
  //   required int sessionId,
  //   required int programId,
  //   required int userId,
  //   required BuildContext context,
  // }) async {
  //   if (!reporFormKey.currentState!.validate()) {
  //     return;
  //   }

  //   if (getReportQuestionsEntity?.data!.any(
  //         (element) => element.options!.isEmpty,
  //       ) ==
  //       true) {
  //     delightfulToast(message: "تعذر ", context: context);
  //     return;
  //   }

  //   postSessionReportLoader = true;
  //   emit(PostSessionReportLoadingState());

  //   // إنشاء map للـ text questions مع الـ controllers
  //   Map<int, String> textAnswers = {};
  //   int textControllerIndex = 0;

  //   for (var question in getReportQuestionsEntity?.data ?? []) {
  //     if (question.type == "text") {
  //       textAnswers[question.id ?? 0] =
  //           noteController[textControllerIndex].text;
  //       textControllerIndex++;
  //     }
  //   }

  //   final result = await postSessionReportUsecase.call(
  //     parameter: PostSessionReportParameters(
  //       data: ReportDataToJson(
  //         meetingSessionId: sessionId,
  //         programId: programId,
  //         reportForType: "user",
  //         reportMakerType: "instructor",
  //         reportQuestion: (getReportQuestionsEntity?.data ?? []).map((e) {
  //           String note = "";
  //           int answer = 10;

  //           if (e.type == "text") {
  //             note = textAnswers[e.id] ?? "";
  //             answer = 10;
  //           } else {
  //             note = "";
  //           }

  //           return ReportQuestion(
  //             reportQuestionId: e.id ?? 0,
  //             answer: answer,
  //             note: note,
  //           );
  //         }).toList(),
  //         clientId: null,
  //         instructorId: loginData?.id ?? -1,
  //         userId: userId,
  //       ),
  //     ),
  //   );

  //   result.fold(
  //     (l) {
  //       postSessionReportLoader = false;
  //       emit(PostSessionReportErrorState(errorMessage: l.message));
  //     },
  //     (r) {
  //       postSessionReportLoader = false;
  //       postSessionReportEntity = r;
  //       postAssignmentOptionModalSheet(context, this);
  //       emit(PostSessionReportSucessState());
  //     },
  //   );
  // }
  // List<TextEditingController> noteController = [];
  // void fillNoteController() {
  //   noteController = List.filled(
  //     getReportQuestionsEntity?.data
  //             ?.where(
  //               (element) => element.type == "text",
  //             )
  //             .length ??
  //         0,
  //     TextEditingController(),
  //   );
  // }

  PostSessionReportEntity? postSessionReportEntity;
  PosSessionReportUsecase postSessionReportUsecase;
  bool postSessionReportLoader = false;

  GlobalKey<FormState> reporFormKey = GlobalKey<FormState>();
  // Future<void> postSessionReport({
  //   required int sessionId,
  //   required int programId,
  //   required int userId,
  //   required BuildContext context,
  // }) async {
  //   if (!reporFormKey.currentState!.validate()) {
  //     return;
  //   }
  //   // LoginDataModel dataModel =
  //   if (getReportQuestionsEntity?.data!.any(
  //         (element) => element.options!.isEmpty,
  //       ) ==
  //       true) {
  //     delightfulToast(message: "تعذر ", context: context);
  //     return;
  //   }
  //   postSessionReportLoader = true;
  //   emit(PostSessionReportLoadingState());
  //   final result = await postSessionReportUsecase.call(
  //     parameter: PostSessionReportParameters(
  //       data: ReportDataToJson(
  //         meetingSessionId: sessionId,
  //         programId: programId,
  //         reportForType: "user",
  //         reportMakerType: "instructor",
  //         /*
  //             var questionList = cubit.getReportQuestionsEntity?.data;
  //           log("this is the length of question list ${questionList?.length}");
  //           cubit.noteController = List.filled(
  //             questionList
  //                     ?.where(
  //                       (element) => element.type == "text",
  //                     )
  //                     .length ??
  //                 0,
  //             TextEditingController(),
  //           );
  //          */
  //         reportQuestion: (getReportQuestionsEntity?.data ?? [])
  //             .map(
  //               (e) => ReportQuestion(
  //                 reportQuestionId: e.id ?? 0,
  //                 answer: 10,
  //                 //
  //                 note: noteController.first.text,
  //               ),
  //             )
  //             .toList(),
  //         clientId: null,
  //         instructorId: loginData?.id ?? -1,
  //         userId: userId,
  //       ),
  //     ),
  //   );
  //   result.fold(
  //     (l) {},
  //     (r) {
  //       postSessionReportLoader = false;
  //       postSessionReportEntity = r;
  //       postAssignmentOptionModalSheet(
  //         context,
  //         this,
  //       );
  //       emit(PostSessionReportSucessState());
  //     },
  //   );
  // }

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
    clearReportData();
    assignmentAddressController.dispose();
    assignmentDeadlineController.dispose();
    assignmentTextController.dispose();
    return super.close();
  }
}
