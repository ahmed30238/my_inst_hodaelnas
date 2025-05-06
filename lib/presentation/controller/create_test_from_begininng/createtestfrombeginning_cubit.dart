import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/enums/question_difficulity_enum.dart';
import 'package:eazifly/core/enums/question_type_enum.dart';
import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/use_cases/post_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_question_usecase.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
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

  // Question Data
  final List<TextEditingController> questionController = [];
  final List<TextEditingController> essayQuestionController = [];
  List<List<TextEditingController>> trueFalseOptionsControllers = [
    List.generate(
        2, (index) => TextEditingController(text: index == 0 ? "صح" : "خطأ")),
  ];

  // State Variables
  int pageIndex = 0;
QuestionType questionType = QuestionType.text;
  // int difficultyRateIndex = 0;
  QuestionDifficulityEnum questionDifficulityEnum = QuestionDifficulityEnum.easy;
  int? programId;
  String? programTitle;
  bool postQuestionLoader = false;
  PostQuestionEntities? postQuestionEntities;

  // Question Management
  final List<Question> questions = [];
  final List<bool> isInitialized = [];
  List<int> optionsIndex = [];
  final List<QuestionType> chosenType = [];
  final List<QuestionDifficulityEnum> difficultyLevel = [];
  final List<QuestionData> questionsData = [];


  int currentQuestionIndex = 0;

  // Constants
  static const List<String> qDifficultyLevelEn = [
    "very_easy",
    "easy",
    "medium",
    "hard",
    "very_hard"
  ];

  static const List<String> qTypeListEn = [
    "text",
    "multiple_choice",
    "true_false"
  ];

  CreateTestFromBeginningCubit({
    required this.postQuestionUsecase,
    this.updateQuestionUsecase,
  }) : super(CreatetestfrombeginningInitial());

  static CreateTestFromBeginningCubit get(context) => BlocProvider.of(context);
  void decrementStepperIndex() {
    stepperIndex--;
    emit(DecrementStepperInexState());
  }

  // App Bar Management
  List<CustomAppBar> appBars(BuildContext context) => [
        CustomAppBar(
          mainTitle: "إنشاء إختبار من البداية",
          leadingText: "عودة",
          leadingIcon: Icons.arrow_back_ios,
          onLeadinTap: stepperIndex > 1
              ? () => decrementStepperIndex()
              : () => Navigator.pop(context),
        ),
        CustomAppBar(
          mainTitle: "السؤال الأول",
          leadingText: "إنشاء إختبار",
          leadingCustomWidth: 105.w,
          isCenterTitle: true,
          onLeadinTap: () => animateToPage(0),
        )
      ];

  List<Widget> createTestScreenList = [
    const SizedBox(),
    const GeneralQuestionSpecificationScreen(),
    const QuestionsScreen(),
    const SizedBox(),
  ];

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

  // Question Type Management
  void changeQTypeIndex(QuestionType type) {
    // if (currentQuestionIndex < questionsData.length) {
    //   questionsData[currentQuestionIndex].typeIndex = type;
    // }
    questionType = type;
    emit(ChangeIndexState());
  }

  void changeDifficultyRateIndex(QuestionDifficulityEnum difficulityEnum) {
    // if (currentQuestionIndex < questionsData.length) {
    //   questionsData[currentQuestionIndex].difficultyIndex = index;
    // }
    questionDifficulityEnum = difficulityEnum;
    emit(ChangeDifficultyRateIndexState());
  }

  void changeTrueFalseQuestionIndex(int index, int questionIndex) {
    if (questionIndex >= optionsIndex.length) {
      optionsIndex.add(index);
    } else {
      optionsIndex[questionIndex] = index;
    }
    emit(ChangeTrueFalseSolIndexIndexState());
  }

  // void changeQuestion(int index) {
  //   currentQuestionIndex = index;
  //   if (index < questionsData.length) {
  //     qTypeIndex = questionsData[index].typeIndex;
  //     difficultyRateIndex = questionsData[index].difficultyIndex;
  //   }
  //   emit(QuestionChangedState());
  // }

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
        options: _getQuestionOptions(
          type: type,
        ),
      ),
    );
  }

  List<QuestionOption> _getQuestionOptions({required String type}) {
    switch (type) {
      case "true_false": // True/False
        return List.generate(
            2,
            (i) => QuestionOption(
                  optionStatus:
                      i == optionsIndex.last ? "correct" : "incorrect",
                  ar: QuestionContent(
                      title: trueFalseOptionsControllers.last[i].text),
                  en: QuestionContent(
                      title: trueFalseOptionsControllers.last[i].text),
                ));

      case "text": // Text
        return List.generate(
          2,
          (i) => QuestionOption(
            optionStatus: "incorrect",
            ar: QuestionContent(title: "text"),
            en: QuestionContent(title: "text"),
          ),
        );

      case "multiple_choice": // Multiple choice
        return List.generate(
            4,
            (i) => QuestionOption(
                  optionStatus:
                      i == optionsIndex.last ? "correct" : "incorrect",
                  ar: QuestionContent(title: questionController[i].text),
                  en: QuestionContent(title: questionController[i].text),
                ));

      default:
        return [];
    }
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

  List<List<String>> hhh = [];
  List<List<String>> ty = [];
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

  // API Operations
  Future<void> postQuestion() async {
    // log("$questions");
    // return;
    postQuestionLoader = true;
    emit(PostQuestionsLoadingState());
    final questionData = QuestionDataToJson(questions: questions);
    final result = await postQuestionUsecase.call(
      parameter: PostQuestionParameters(data: questionData),
    );

    result.fold(
      (failure) {
        postQuestionLoader = false;
        emit(PostQuestionsErrorState(errorMessage: failure.message));
      },
      (success) {
        postQuestionLoader = false;
        postQuestionEntities = success;
        emit(PostQuestionsSuccessState());
      },
    );
    clearQuestionControllers();
  }

  void clearQuestionControllers() {
    for (var controller in questionController) {
      controller.clear();
    }
    questions.clear();
    emit(ClearAfterPostQuestion());
  }

  @override
  Future<void> close() {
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
