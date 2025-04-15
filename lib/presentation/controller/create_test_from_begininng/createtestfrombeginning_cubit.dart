import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/entities/update_question_entities.dart';
import 'package:eazifly/domain/use_cases/post_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_question_usecase.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateTestFromBeginningCubit extends Cubit<CreatetestfrombeginningState> {
  final PostQuestionUsecase postQuestionUsecase;
  final UpdateQuestionUsecase? updateQuestionUsecase;

  CreateTestFromBeginningCubit({
    required this.postQuestionUsecase,
    this.updateQuestionUsecase,
  }) : super(CreatetestfrombeginningInitial());

  static CreateTestFromBeginningCubit get(context) => BlocProvider.of(context);

  // Controllers and State Management
  final GlobalKey<FormState> programFormKey = GlobalKey<FormState>();
  final PageController pageController = PageController(
    initialPage: 0,
    keepPage: true,
  );

  int pageIndex = 0;
  int qTypeIndex = 0;
  int difficultyRateIndex = 0;
  int? programId;

  // Question Data
  final List<TextEditingController> questionController = [];
  final List<TextEditingController> essayQuestionController = [];
  final List<Question> questions = [];
  final List<bool> isInitialized = [];
  List<int> optionsIndex = [];
  List<String> chosenType = [];
  List<String> difficultyLevel = []; //very_easy,easy,medium,hard,very_hard

  // Constants
  static const List<String> qDifficultyLevelEn = [
    "very_easy",
    "easy",
    "medium",
    "hard",
    "very_hard",
  ];

  static const List<String> qTypeListEn = [
    "text",
    "multiple_choice",
    "true_false",
  ];

  // True/False Options
  List<List<TextEditingController>> trueFalseOptionsControllers = [
    List.generate(
      2,
      (index) => TextEditingController(text: index == 0 ? "صح" : "خطأ"),
    ),
  ];

  // App Bar Management
  List<CustomAppBar> appBars(BuildContext context) {
    emit(ChangeAppBarState());
    return [
      CustomAppBar(
        mainTitle: "إنشاء إختبار من البداية",
        leadingText: "عودة",
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: () => Navigator.pop(context),
      ),
      CustomAppBar(
        mainTitle: "السؤال الأول",
        leadingText: "إنشاء إختبار",
        leadingCustomWidth: 105.w,
        isCenterTitle: true,
        onLeadinTap: () => animateToPage(0),
      )
    ];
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

  // Question Type Management
  void changeQTypeIndex(int index) {
    qTypeIndex = index;
    emit(ChangeIndexState());
  }

  void changeDifficultyRateIndex(int index) {
    difficultyRateIndex = index;
    emit(ChangeDifficultyRateIndexState());
  }

  int programIdMethod(int id) {
    programId = id;
    return programId ?? 0;
  }

  // True/False Question Management
  void changeTrueFalseQuestionIndex(int index, int questionIndex) {
    if (questionIndex >= optionsIndex.length) {
      optionsIndex.add(index);
    } else {
      optionsIndex[questionIndex] = index;
    }

    final options = List.generate(
      2,
      (i) => QuestionOption(
        optionStatus: i == index ? "correct" : "incorrect",
        ar: QuestionContent(
            title: trueFalseOptionsControllers[questionIndex][i].text),
        en: QuestionContent(
            title: trueFalseOptionsControllers[questionIndex][i].text),
      ),
    );

    emit(ChangeTrueFalseSolIndexIndexState());
  }

  // Question Management
  bool validateForm() {
    return questionController.every((c) => c.text.isNotEmpty);
  }

  void fillQuestionList(int questionIndex, String questionText) {
    log("Program ID is $programId");

    questions.add(
      Question(
        type: qTypeListEn[qTypeIndex],
        level: qDifficultyLevelEn[difficultyRateIndex],
        mark: 10, // Default mark, can be made configurable
        programId: programId ?? -1,
        ar: QuestionContent(title: questionText),
        en: QuestionContent(title: questionText),
        options: _getQuestionOptions(),
      ),
    );
  }

  List<QuestionOption> _getQuestionOptions() {
    if (qTypeIndex == 2) {
      // True/False question
      return List.generate(
        2,
        (i) => QuestionOption(
          optionStatus: i == optionsIndex.last ? "correct" : "incorrect",
          ar: QuestionContent(title: trueFalseOptionsControllers.last[i].text),
          en: QuestionContent(title: trueFalseOptionsControllers.last[i].text),
        ),
      );
    }
    // Add logic for other question types here
    return [];
  }

  void submitQuestions() {
    for (int i = 0; i < questionController.length; i++) {
      final currentText = questionController[i].text;
      if (currentText.isNotEmpty) {
        fillQuestionList(i, currentText);
      }
    }
  }

  PostQuestionEntities? postQuestionEntities;
  bool postQuestionLoader = false;
  // API Operations
  Future<void> postQuestion() async {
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
        clearQuestionControllers();
      },
    );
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
