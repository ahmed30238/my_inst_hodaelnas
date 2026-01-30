import 'dart:developer';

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
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/base_usecase/base_usecase.dart';
import '../../../core/no_return_data_model/no_return_data_entity.dart';
import '../../../data/models/sessions/rate_meeting_session/rate_meting_session_to_json.dart';
import '../../../domain/entities/get_rate_options_entity.dart';
import '../../../domain/use_cases/get_rate_options_use_case.dart';
import '../../../domain/use_cases/rate_meeting_session_use_case.dart';

class LectureReportCubit extends Cubit<LecturereportState> {
  LectureReportCubit({
    required this.postSessionAssignmentUsecase,
    required this.getReportQuestionsUseCase,
    required this.postSessionReportUsecase,
    required this.rateMeetingSessionUseCase,
    required this.getRateOptionsUseCase,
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
    log("$rate");
    emit(UpdateRateState());
  }

  bool addAssignment = false;

  onAddAssignment(bool value) {
    addAssignment = value;
    emit(ToggleAddAssignmentState());
  }

  //! ############# API #############
  // الحل الكامل: تعديل دالة loadMoreReportQuestions

void loadMoreReportQuestions({required int programId}) async {
  if (hasMore && !isLoadingMore) {
    log("try to load more");
    await getReportQuestion(isLoadMore: true, programId: programId);
    // بعد ما تحمل الأسئلة الجديدة، املأ الـ controllers
    fillAnswerController();
    fillNoteController();
  }
}

// ===================================
// تعديل fillNoteController عشان تتعامل مع الـ existing controllers
// ===================================

void fillNoteController() {
  int totalQuestionsCount = getReportQuestionsEntity?.data?.length ?? 0;
  int currentControllersCount = noteController.length;

  if (currentControllersCount < totalQuestionsCount) {
    // أضف controllers جديدة للأسئلة الجديدة فقط
    int controllersToAdd = totalQuestionsCount - currentControllersCount;
    noteController.addAll(
      List.generate(
        controllersToAdd,
        (index) => TextEditingController(),
      ),
    );
  } else if (currentControllersCount > totalQuestionsCount) {
    // لو عدد الـ controllers أكتر، احذف الزيادة
    for (int i = currentControllersCount - 1; i >= totalQuestionsCount; i--) {
      noteController[i].dispose();
      noteController.removeAt(i);
    }
  }
}

// ===================================
// نفس الشيء لـ fillAnswerController
// ===================================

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

  // للـ text controllers
  int currentTextControllers = answerController.length;
  if (currentTextControllers < textQuestionsCount) {
    answerController.addAll(
      List.generate(
        textQuestionsCount - currentTextControllers,
        (index) => TextEditingController(),
      ),
    );
  } else if (currentTextControllers > textQuestionsCount) {
    for (int i = currentTextControllers - 1; i >= textQuestionsCount; i--) {
      answerController[i].dispose();
      answerController.removeAt(i);
    }
  }

  // للـ number controllers
  int currentNumberControllers = numberController.length;
  if (currentNumberControllers < numberQuestionsCount) {
    numberController.addAll(
      List.generate(
        numberQuestionsCount - currentNumberControllers,
        (index) => TextEditingController(),
      ),
    );
  } else if (currentNumberControllers > numberQuestionsCount) {
    for (int i = currentNumberControllers - 1; i >= numberQuestionsCount; i--) {
      numberController[i].dispose();
      numberController.removeAt(i);
    }
  }
}

// ===================================
// وكمان إضافة safety check في postSessionReport
// ===================================

Future<void> postSessionReport({
  required int sessionId,
  required int programId,
  required List<int> userId,
}) async {
  postSessionReportLoader = true;
  emit(PostSessionReportLoadingState());

  Map<int, String> textAnswers = {};
  Map<int, String> numberAnswers = {};
  int textControllerIndex = 0;
  int numberControllerIndex = 0;

  for (ReportQuestionModel question in getReportQuestionsEntity?.data ?? []) {
    if (question.type == "text") {
      if (textControllerIndex < answerController.length) {
        textAnswers[question.id ?? 0] =
            answerController[textControllerIndex].text;
      }
      textControllerIndex++;
    } else if (question.type == "number") {
      if (numberControllerIndex < numberController.length) {
        numberAnswers[question.id ?? 0] =
            numberController[numberControllerIndex].text;
      }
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
              String note = questionIndex < noteController.length 
                  ? noteController[questionIndex].text 
                  : "";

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
        instructorId: null,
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
        emit(PostSessionReportErrorState(errorMessage: r.message ?? ""));
      } else if (r.status == 500) {
        emit(PostSessionReportErrorState(errorMessage: r.message ?? ""));
        return;
      }
      emit(PostSessionReportSucessState());
    },
  );
}

  PostSessionAssignmentUsecase postSessionAssignmentUsecase;
  PostSessionAssignmentEntities? postSessionAssignmentEntities;
  bool postSessionAssignmentLoader = false;

  Future<void> postSessionAssignment({required int sessionId}) async {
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

  // void fillAnswerController() {
  //   int textQuestionsCount =
  //       getReportQuestionsEntity?.data
  //           ?.where((element) => element.type == "text")
  //           .length ??
  //       0;
  //   int numberQuestionsCount =
  //       getReportQuestionsEntity?.data
  //           ?.where((element) => element.type == "number")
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
  //   if (numberController.length != numberQuestionsCount) {
  //     for (var controller in numberController) {
  //       controller.dispose();
  //     }
  //   }
  //   numberController = List.generate(
  //     numberQuestionsCount,
  //     (index) => TextEditingController(),
  //   );
  // }

  // void fillNoteController() {
  //   int totalQuestionsCount = getReportQuestionsEntity?.data?.length ?? 0;

  //   if (noteController.length != totalQuestionsCount) {
  //     for (var controller in noteController) {
  //       controller.dispose();
  //     }

  //     noteController = List.generate(
  //       totalQuestionsCount,
  //       (index) => TextEditingController(),
  //     );
  //   }
  // }

  void setDropdownAnswer(int questionId, int answerId) {
    dropdownAnswers[questionId] = answerId;
    emit(UpdateDropdownAnswerState());
  }

  // Future<void> postSessionReport({
  //   required int sessionId,
  //   required int programId,
  //   required List<int> userId,
  // }) async {
  //   postSessionReportLoader = true;
  //   emit(PostSessionReportLoadingState());

  //   Map<int, String> textAnswers = {};
  //   Map<int, String> numberAnswers = {};
  //   int textControllerIndex = 0;
  //   int numberControllerIndex = 0;

  //   for (ReportQuestionModel question in getReportQuestionsEntity?.data ?? []) {
  //     if (question.type == "text") {
  //       textAnswers[question.id ?? 0] =
  //           answerController[textControllerIndex].text;
  //       textControllerIndex++;
  //     } else if (question.type == "number") {
  //       numberAnswers[question.id ?? 0] =
  //           numberController[numberControllerIndex].text;
  //       numberControllerIndex++;
  //     }
  //   }

  //   final result = await postSessionReportUsecase.call(
  //     parameter: PostSessionReportParameters(
  //       data: ReportDataToJson(
  //         meetingSessionId: sessionId,
  //         programId: programId,
  //         reportForType: "user",
  //         reportMakerType: "instructor",
  //         reportQuestion: (getReportQuestionsEntity?.data ?? [])
  //             .asMap()
  //             .entries
  //             .map((entry) {
  //               int questionIndex = entry.key;
  //               ReportQuestionModel question = entry.value;

  //               String? answer;
  //               int? reportQuestionAnswerId;
  //               String note = noteController[questionIndex].text;

  //               if (question.type == "text") {
  //                 answer = textAnswers[question.id] ?? "";
  //                 reportQuestionAnswerId = null;
  //               } else if (question.type == "number") {
  //                 answer = numberAnswers[question.id] ?? "";
  //                 reportQuestionAnswerId = null;
  //               } else {
  //                 answer = null;
  //                 reportQuestionAnswerId = dropdownAnswers[question.id];
  //               }

  //               return ReportQuestion(
  //                 reportQuestionId: question.id ?? 0,
  //                 answer: answer,
  //                 reportQuestionAnswerId: reportQuestionAnswerId,
  //                 note: note,
  //               );
  //             })
  //             .toList(),
  //         clientId: null,
  //         instructorId: null,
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

  //       if (r.status == 403) {
  //         emit(PostSessionReportErrorState(errorMessage: r.message ?? ""));
  //       } else if (r.status == 500) {
  //         emit(PostSessionReportErrorState(errorMessage: r.message ?? ""));
  //         return;
  //       }
  //       emit(PostSessionReportSucessState());
  //     },
  //   );
  // }

  void clearReportData() {
    for (var controller in answerController) {
      controller.dispose();
    }
    for (var controller in numberController) {
      controller.dispose();
    }
    for (var controller in noteController) {
      controller.dispose();
    }
    answerController.clear();
    numberController.clear();
    dropdownAnswers.clear();
  }

  final ScrollController _reportQuestionScrollController = ScrollController();

  ScrollController get reportQuestionScrollController =>
      _reportQuestionScrollController;

  void initController(int programId) {
    _reportQuestionScrollController.addListener(() {
      if (_reportQuestionScrollController.position.pixels >=
          _reportQuestionScrollController.position.maxScrollExtent * .9) {
        loadMoreReportQuestions(
          programId: programId
        );
      }
    });
  }

  GetReportQuestionsEntity? getReportQuestionsEntity;
  GetReportQuestionsUseCase getReportQuestionsUseCase;
  bool getReportQuestionsLoader = false;
  int currentPage = 1;
  static const perPage = 10;
  bool isLoadingMore = false;
  bool hasMore = false;

  Future<void> getReportQuestion({
    bool isLoadMore = false,
    required int programId,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      getReportQuestionsLoader = true;
      hasMore = true;
      getReportQuestionsEntity = null;
      emit(GetReportQuestionsLoadingState());
    } else {
      if (isLoadingMore || !hasMore) return;
      isLoadingMore = true;
      emit(GetReportQuestionsLoadingMoreState());
    }

    var res = await getReportQuestionsUseCase.call(
      parameter: GetReportQuestionsParameter(
        currentPage: currentPage,
        perPage: perPage,
        programId: programId,
      ),
    );
    res.fold(
      (l) {
        isLoadingMore = false;
        if (isLoadMore) {
          emit(
            GetReportQuestionsLoadingMoreErrorState(errorMessage: l.message),
          );
        } else {
          getReportQuestionsLoader = false;
          emit(GetReportQuestionsErrorState(errorMessage: l.message));
        }
      },
      (r) {
        log("for debug thing total is ${r.meta?.total}");
        log("for debug thing last page is ${r.meta?.lastPage}");
        log("for debug thing total is ${r.meta?.currentPage}");
        isLoadingMore = false;
        if (isLoadMore && getReportQuestionsEntity != null) {
          if (r.data != null) {
            getReportQuestionsEntity?.data?.addAll(r.data!);
          }
          if (r.meta != null) {
            getReportQuestionsEntity?.meta = r.meta;
          }
        } else {
          getReportQuestionsEntity = r;
        }

        if (r.meta != null) {
          hasMore = currentPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMore = (r.data?.length ?? 0) >= perPage;
        }
        currentPage++;
        getReportQuestionsLoader = false;
        emit(GetReportQuestionsSuccessState());
      },
    );
  }

  // void loadMoreReportQuestions({required int programId}) {
  //   if (hasMore && !isLoadingMore) {
  //     log("try to load more");
  //     getReportQuestion(isLoadMore: true,programId: programId);
  //     fillAnswerController();
  //     fillNoteController();
  //   }
  // }

  PostSessionReportEntity? postSessionReportEntity;
  PosSessionReportUsecase postSessionReportUsecase;
  bool postSessionReportLoader = false;

  GlobalKey<FormState> reportFormKey = GlobalKey<FormState>();

  clearAssignmentFields() {
    assignmentAddressController.clear();
    assignmentDeadlineController.clear();
    assignmentTextController.clear();
  }

  // rate session
  List<int> rateOptionId = [];
  List<String> rateOptionTitle = [];

  final TextEditingController instructorNoteController =
      TextEditingController();
  RateMeetingSessionUseCase rateMeetingSessionUseCase;
  NoReturnDataEntity? rateMeetingSessionEntity;
  bool rateMeetingSessionLoader = false;

  Future<void> rateMeetingSession({required int sessionId}) async {
    rateMeetingSessionLoader = true;
    emit(RateMeetingSessionLoadingState());
    if (rateOptionId.isEmpty) return;
    var res = await rateMeetingSessionUseCase.call(
      parameter: RateMeetingSessionToJson(
        sessionId: sessionId,
        instructorRate: rate,
        rateOptionIds: rateOptionId,
        instructorNote: instructorNoteController.text,
      ),
    );
    res.fold(
      (l) {
        rateMeetingSessionLoader = false;
        emit(RateMeetingSessionErrorState(errorMessage: l.message));
      },
      (r) {
        rateMeetingSessionEntity = r;
        rateMeetingSessionLoader = false;
        emit(RateMeetingSessionSuccessState());
      },
    );
  }

  GetRateOptionsEntity? getRateOptionsEntity;
  GetRateOptionsUseCase getRateOptionsUseCase;
  bool getRateOptionsLoader = false;

  Future<void> getRateOptions() async {
    getRateOptionsLoader = true;
    rateOptionTitle = [];
    rateOptionId = [];
    emit(GetRateOptionsLoadingState());
    var res = await getRateOptionsUseCase.call(parameter: NoParameter());
    res.fold(
      (l) {
        getRateOptionsLoader = false;
        emit(GetRateOptionsErrorState(errorMessage: l.message));
      },
      (r) {
        getRateOptionsEntity = r;
        getRateOptionsLoader = false;
        fillOptionsValue();
        emit(GetRateOptionsSuccessState());
      },
    );
  }

  List<bool> optionsValue = [];

  void fillOptionsValue() {
    optionsValue = List.filled(getRateOptionsEntity?.data?.length ?? 0, false);
  }

  void onUpdateOptionsValue(int index, bool value) {
    optionsValue[index] = value;
    if (optionsValue[index]) {
      rateOptionId.add(getRateOptionsEntity?.data?[index].id ?? 0);
      rateOptionTitle.add(getRateOptionsEntity?.data?[index].title ?? "");
    } else {
      if (rateOptionId.contains(getRateOptionsEntity?.data?[index].id)) {
        rateOptionId.remove(getRateOptionsEntity?.data?[index].id);
        rateOptionTitle.remove(getRateOptionsEntity?.data?[index].title);
      }
    }
    log("$optionsValue");
    log("rate options ids $rateOptionId");
    emit(UpdateOptionsValueState());
  }

  // Future<void> submitSessionData({
  //   required int sessionId,
  //   required int programId,
  //   required int userId,
  //   required bool hasAssignment,
  // }) async {
  //   try {
  //     // 1. Post Report
  //     await postSessionReport(
  //       sessionId: sessionId,
  //       programId: programId,
  //       userId: userId,
  //     );
  //
  //     // 2. Rate Session
  //     await rateMeetingSession(sessionId: sessionId);
  //
  //     // 3. Post Assignment if needed
  //     if (!noAssignment) {
  //       await postSessionAssignment(sessionId: sessionId);
  //     }
  //
  //     emit(AllSessionDataSubmittedSuccessState());
  //   } catch (e) {
  //     emit(SessionDataSubmissionErrorState(errorMessage: e.toString()));
  //   }
  // }

  @override
  Future<void> close() {
    clearReportData();
    instructorNoteController.dispose();
    assignmentAddressController.dispose();
    assignmentDeadlineController.dispose();
    assignmentTextController.dispose();
    _reportQuestionScrollController.dispose();

    return super.close();
  }
}
