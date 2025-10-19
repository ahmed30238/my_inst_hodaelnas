import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_dialog.dart';
import 'package:eazifly/core/enums/question_difficulity_enum.dart';
import 'package:eazifly/core/enums/question_type_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/data/models/quiz/assign_user_to_quiz_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_with_new_question_tojson.dart';
import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:eazifly/domain/entities/assign_users_to_quiz_entities.dart';
import 'package:eazifly/domain/entities/get_program_users_entities.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/entities/post_quiz_with_new_question_entities.dart';
import 'package:eazifly/domain/use_cases/assign_users_to_quiz_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_users_usecase.dart';
import 'package:eazifly/domain/use_cases/post_question_usecase.dart';
import 'package:eazifly/domain/use_cases/post_quiz_with_new_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_question_usecase.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/choose_studens_body.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/general_question_specification_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/questions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateTestFromBeginningCubit extends Cubit<CreatetestfrombeginningState> {
  // Dependencies
  final PostQuestionUsecase postQuestionUsecase;
  final UpdateQuestionUsecase? updateQuestionUsecase;

  // Controllers
  final GlobalKey<FormState> generalQuestionSpecificationFormKey =
      GlobalKey<FormState>();
  final GlobalKey<FormState> questionListFormKey = GlobalKey<FormState>();
  final PageController pageController = PageController(initialPage: 0);
  final TextEditingController programTitleController = TextEditingController();
  final TextEditingController numberOfQuestion = TextEditingController();
  final TextEditingController deadlineController = TextEditingController();
  final TextEditingController titleController = TextEditingController();

  // Question Data
  final List<TextEditingController> questionController = [];
  final List<TextEditingController> essayQuestionController = [];
  final List<List<TextEditingController>> multipleChoicesControllers = [];
  final List<List<TextEditingController>> trueFalseOptionsControllers = [];
  GetProgramUsersEntities? getProgramUsersEntities;
  GetProgramUsersUsecase getProgramUsersUsecase;
  bool getProgramUsersLoader = false;

  void getProgramUsers() async {
    getProgramUsersLoader = true;
    emit(GetProgramUsersLoadingState());
    final res = await getProgramUsersUsecase.call(
      parameter: GetProgramUsersParameters(programId: programId ?? -1),
    );
    res.fold(
      (l) {
        getProgramUsersLoader = false;
        emit(GetProgramUsersErrorState(errorMessage: l.message));
      },
      (r) {
        getProgramUsersLoader = false;
        getProgramUsersEntities = r;
        emit(GetProgramUsersSuccessState());
      },
    );
  }

  // State Variables
  int pageIndex = 0;

  // int difficultyRateIndex = 0;
  QuestionType questionType = QuestionType.text;
  QuestionDifficulityEnum questionDifficulityEnum =
      QuestionDifficulityEnum.easy;
  int? programId;
  String? programTitle;
  bool postQuestionLoader = false;
  PostQuestionEntities? postQuestionEntities;

  // Question Management
  List<Question> questions = [];
  final List<bool> isInitialized = [];
  List<int> trueFalseOptionsIndex = [];
  List<int> changeMultibleChoiceQuestionIndex = [];
  List<QuestionType> chosenType = [];
  final List<QuestionDifficulityEnum> difficultyLevel = [];
  final List<QuestionData> questionsData = [];

  CreateTestFromBeginningCubit({
    required this.postQuestionUsecase,
    required this.postQuizWithNewQuestionUsecase,
    this.updateQuestionUsecase,
    required this.assignUsersToQuizUsecase,
    required this.getProgramUsersUsecase,
  }) : super(CreatetestfrombeginningInitial());

  static CreateTestFromBeginningCubit get(context) => BlocProvider.of(context);

  void decrementStepperIndex() {
    stepperIndex--;
    emit(DecrementStepperInexState());
  }

  // App Bar Management
  List<CustomAppBar> appBars(BuildContext context) {
    return [
      CustomAppBar(
        mainTitle: "إنشاء إختبار من البداية",
        leadingText: "عودة",
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: stepperIndex > 1
            ? () => decrementStepperIndex()
            : () => Navigator.pop(context),
      ),
      CustomAppBar(
        mainTitle: "السؤال ${questionType.requestValue.length + 1}",
        leadingText: "إنشاء إختبار",
        leadingCustomWidth: 105.w,
        isCenterTitle: true,
        onLeadinTap: () => animateToPage(0),
      ),
    ];
  }

  List<Widget> createTestScreenList = [
    const SizedBox(),
    const GeneralQuestionSpecificationScreen(),
    const QuestionsScreen(),
    const ChooseStudensBody(),
  ];
  List<bool> checked = [];
  bool isAllChecked = false;

  void changeAllCheckedValue() {
    isAllChecked = !isAllChecked;
    emit(ChangeIsAllCheckedState());
  }

  changeCheckBoxVal(int btnNum) {
    checked[btnNum] = !checked[btnNum];
    emit(CheckBoxValState());
  }

  // Navigation Methods
  void pageChanged(int index) {
    pageIndex = index;
    emit(ChangePageIndexState());
  }

  void animateToPage(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(microseconds: 500),
      curve: Curves.bounceInOut,
    );
    pageChanged(index);
  }

  List<int> selectedUsersIds = [];

  void selectUser(int userId) {
    if (selectedUsersIds.contains(userId)) {
      log("removed user id => $userId");
      selectedUsersIds.remove(userId);
    } else {
      log("added user id => $userId");
      selectedUsersIds.add(userId);
    }
    log("$selectedUsersIds");
    emit(SelectedUsersIdsState());
  }

  AssignUsersToQuizEntities? assignUsersToQuizEntities;
  AssignUsersToQuizUsecase assignUsersToQuizUsecase;
  bool assignUsersToQuizLoader = false;

  Future<void> assignUsersToQuiz(BuildContext context) async {
    assignUsersToQuizLoader = true;
    emit(GetProgramUsersLoadingState());
    final res = await assignUsersToQuizUsecase.call(
      parameter: AssignUsersToQuizParameters(
        data: AssignUsersToQuizToJson(
          programId: programId ?? -1,
          quizId: postQuizWithNewQuestionEntities?.data?.id ?? -1,
          userIds: selectedUsersIds,
        ),
      ),
    );
    res.fold(
      (l) {
        assignUsersToQuizLoader = false;
        emit(GetProgramUsersErrorState(errorMessage: l.message));
      },
      (r) {
        assignUsersToQuizLoader = false;
        showAdaptiveDialog(
          context: context,
          builder: (context) => const CustomDialog(
            title: "جاري مراجعة الأسئلة قبل النشر",
            subTitle:
                "يُرجى الانتظار حتى يتم التحقق من صحة جميع الأسئلة قبل نشر الاختبار.",
            loader: true,
          ),
          barrierDismissible: true,
        );
        Future.delayed(const Duration(seconds: 2), () {
          if (context.mounted) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RoutePaths.layoutPath,
              (route) => false,
            );
          }
        });
        assignUsersToQuizEntities = r;
        emit(GetProgramUsersSuccessState());
      },
    );
  }

  deleteQuestion(int index) {
    chosenType.removeAt(index);
    difficultyLevel.removeAt(index);
    isInitialized.removeAt(index);
    questionController.removeAt(index);
    essayQuestionController.removeAt(index);
    emit(DeleteQuestionState());
  }

  void changeQType(QuestionType type) {
    questionType = type;
    emit(ChangeIndexState());
  }

  void changeDifficultyRate(QuestionDifficulityEnum difficulityEnum) {
    questionDifficulityEnum = difficulityEnum;
    emit(ChangeDifficultyRateIndexState());
  }

  changeTrueFalseQuestionIndex(int index, {required int qIndex}) {
    trueFalseOptionsIndex[qIndex] = index;

    // if (questionIndex >= trueFalseOptionsIndex.length) {
    //   trueFalseOptionsIndex.add(index);
    // } else {
    //   trueFalseOptionsIndex[questionIndex] = index;
    // }
    emit(ChangeTrueFalseSolIndexIndexState());
  }

  List<int> multiOptionsIndex = [];

  changeMultiOptionIndex(int index, {required int qIndex}) {
    multiOptionsIndex[qIndex] = index;
    emit(ChangeMultiOptionsIndexState());
  }

  // Question Data Management
  int programIdMethod(int id) {
    programId = id;
    return programId ?? 0;
  }

  String updateProgramTitle(String title) {
    programTitleController.text = title;
    return programTitle = title;
  }

  // Question Creation
  void fillQuestionList({
    required int questionIndex,
    required String questionText,
    required String level,
    required String type,
  }) {
    log("Program ID is ${programId ?? 'not set'}");
    questions.add(
      Question(
        type: type,
        level: level,
        mark: 10,
        programId: programId ?? 0,
        ar: QuestionContent(title: questionText),
        en: QuestionContent(title: questionText),
        options: _getQuestionOptions(type: type, qIndex: questionIndex),
      ),
    );
  }

  List<QuestionOption> _getQuestionOptions({
    required String type,
    required int qIndex,
  }) {
    return switch (type) {
      "true_false" => // True/False
      List.generate(
        2,
        (i) => QuestionOption(
          optionStatus: i == trueFalseOptionsIndex[qIndex]
              ? "correct"
              : "incorrect",
          ar: QuestionContent(
            title: trueFalseOptionsControllers[qIndex][i].text,
          ),
          en: QuestionContent(
            title: trueFalseOptionsControllers[qIndex][i].text,
          ),
        ),
      ),
      "text" => // Text
      List.generate(
        2,
        (i) => QuestionOption(
          optionStatus: "incorrect",
          ar: QuestionContent(title: essayQuestionController[qIndex].text),
          en: QuestionContent(title: essayQuestionController[qIndex].text),
        ),
      ),
      "multiple_choice" => List.generate(4, (i) {
        return QuestionOption(
          optionStatus: i == multiOptionsIndex[qIndex]
              ? "correct"
              : "incorrect",
          ar: QuestionContent(
            title: multipleChoicesControllers[qIndex][i].text,
          ),
          en: QuestionContent(
            title: multipleChoicesControllers[qIndex][i].text,
          ),
        );
      }),
      _ => [],
    };
  }

  int stepperIndex = 1;

  void changeStepperIndex(int index) {
    stepperIndex = index;
    emit(ChangeStepperInexState());
  }

  void incrementStepperIndex() {
    stepperIndex++;
    emit(IncrementStepperInexState());
  }

  void submitQuestions() {
    for (int i = 0; i < questionController.length; i++) {
      final currentText = questionController[i].text;
      final currentLevel = difficultyLevel.elementAt(i);
      final currentType = chosenType.elementAt(i);
      if (currentText.isNotEmpty) {
        fillQuestionList(
          questionIndex: i,
          questionText: currentText,
          level: currentLevel.requestValue,
          type: currentType.requestValue,
        );
      }
    }
  }

  PostQuizWithNewQuestionEntities? postQuizWithNewQuestionEntities;
  PostQuizWithNewQuestionUsecase postQuizWithNewQuestionUsecase;

  //! في حالة ان عدد الاختيارات كان متغير مش ثابت 4 اختيارات
  // List<int> multipleChoicesCount = [];
  // void incrementMultipleChoice(int counter) {
  //   multipleChoicesCount[counter]++;
  //   emit(IncrementMultipleChoiceCountState());
  // }

  // void decrementMultipleChoice(int qIndex) {
  //   if (multipleChoicesCount[qIndex] > 2) {
  //     multipleChoicesCount[qIndex]--;
  //   }
  //   emit(DecrementMultipleChoiceCountState());
  // }

  postQuizWithNewQuestion(BuildContext context) async {
    postQuestionLoader = true;
    emit(PostQuizWithNewQuestionLoadingState());
    final quizData = PostQuizWithNewQuestionTojson(
      deadline: deadlineController.text,
      numberOfQuestions: int.parse(numberOfQuestion.text),
      title: titleController.text,
      programId: programId ?? -1,
      questions: questions,
    );
    final result = await postQuizWithNewQuestionUsecase.call(
      parameter: PostQuizWithNewQuestionParameters(data: quizData),
    );

    result.fold(
      (failure) {
        postQuestionLoader = false;
        emit(PostQuizWithNewQuestionErrorState(errorMessage: failure.message));
      },
      (success) {
        postQuestionLoader = false;
        postQuizWithNewQuestionEntities = success;
        delightfulToast(message: success.message ?? "", context: context);
        incrementStepperIndex();
        emit(PostQuizWithNewQuestionSuccessState());
      },
    );
    questions = [];
    chosenType = [];
    log("Quiz Posted");
    clearQuestionControllers();
  }

  Future<void> initPostQuizCycle(BuildContext context) async {
    submitQuestions();
    await postQuizWithNewQuestion(context);
  }

  // API Operations
  //! not used
  // Future<void> postQuestion() async {
  //   // log("$questions");
  //   // return;
  //   postQuestionLoader = true;
  //   emit(PostQuestionsLoadingState());
  //   final questionData = QuestionDataToJson(questions: questions);
  //   final result = await postQuestionUsecase.call(
  //     parameter: PostQuestionParameters(data: questionData),
  //   );

  //   result.fold(
  //     (failure) {
  //       postQuestionLoader = false;
  //       emit(PostQuestionsErrorState(errorMessage: failure.message));
  //     },
  //     (success) {
  //       postQuestionLoader = false;
  //       postQuestionEntities = success;
  //       emit(PostQuestionsSuccessState());
  //     },
  //   );
  //   questions = [];
  //   chosenType = [];
  //   log("Quiz Posted");
  //   clearQuestionControllers();
  // }

  void clearQuestionControllers() {
    for (var controller in questionController) {
      controller.clear();
    }
    questions.clear();
    emit(ClearAfterPostQuestion());
  }

  @override
  Future<void> close() {
    for (var controllerList in multipleChoicesControllers) {
      for (var controller in controllerList) {
        controller.dispose();
      }
    }
    titleController.dispose();
    pageController.dispose();
    programTitleController.dispose();
    numberOfQuestion.dispose();
    deadlineController.dispose();

    for (var controller in questionController) {
      controller.dispose();
    }

    for (var controller in essayQuestionController) {
      controller.dispose();
    }

    for (var controllerList in trueFalseOptionsControllers) {
      for (var controller in controllerList) {
        controller.dispose();
      }
    }

    return super.close();
  }
}

class QuestionData {
  final String questionText;
  int typeIndex;
  int difficultyIndex;
  final List<QuestionOption> options;

  QuestionData({
    required this.questionText,
    required this.typeIndex,
    required this.difficultyIndex,
    required this.options,
  });
}
