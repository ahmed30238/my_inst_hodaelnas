import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/enums/question_difficulity_enum.dart';
import 'package:eazifly/core/enums/question_type_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/quiz/post_quiz_with_new_question_tojson.dart';
import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/entities/post_quiz_with_new_question_entities.dart';
import 'package:eazifly/domain/use_cases/post_question_usecase.dart';
import 'package:eazifly/domain/use_cases/post_quiz_with_new_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_question_usecase.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/choose_studens_body.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/general_question_specification_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/questions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateTestFromBeginningCubit extends Cubit<CreatetestfrombeginningState> {
  // Dependencies
  final PostQuestionUsecase postQuestionUseCase;
  final UpdateQuestionUsecase? updateQuestionUseCase;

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

  // State Variables
  int pageIndex = 0;

  // int difficultyRateIndex = 0;
  QuestionType questionType = QuestionType.text;
  QuestionDifficulityEnum questionDifficulityEnum =
      QuestionDifficulityEnum.easy;

  String? programTitle;
  bool postQuestionLoader = false;
  PostQuestionEntities? postQuestionEntities;

  // Question Management
  List<Question> questions = [];
  final List<bool> isInitialized = [];
  List<int> trueFalseOptionsIndex = [];
  List<int> changeMultipleChoiceQuestionIndex = [];
  List<QuestionType> chosenType = [];
  final List<QuestionDifficulityEnum> difficultyLevel = [];
  final List<QuestionData> questionsData = [];

  CreateTestFromBeginningCubit({
    required this.postQuestionUseCase,
    required this.postQuizWithNewQuestionUsecase,
    this.updateQuestionUseCase,
  }) : super(CreatetestfrombeginningInitial());

  static CreateTestFromBeginningCubit get(context) => BlocProvider.of(context);

  void decrementStepperIndex() {
    stepperIndex--;
    emit(DecrementStepperInexState());
  }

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
    const ChooseStudentsBody(),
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
    emit(ChangeTrueFalseSolIndexIndexState());
  }

  List<int> multiOptionsIndex = [];

  changeMultiOptionIndex(int index, {required int qIndex}) {
    multiOptionsIndex[qIndex] = index;
    emit(ChangeMultiOptionsIndexState());
  }

  void fillQuestionList({
    required int questionIndex,
    required String questionText,
    required String level,
    required String type,
    required int programId,
  }) {
    log("Program ID is $programId");
    questions.add(
      Question(
        type: type,
        level: level,
        mark: 10,
        programId: programId,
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
      "true_false" => List.generate(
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
      "text" => List.generate(
        2,
        (i) => QuestionOption(
          optionStatus: "correct",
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

  Future<void> handleStepperAction(BuildContext context) async {
    switch (stepperIndex) {
      case 1:
        _handleGeneralSpecStep(context);
        break;

      case 2:
        await _handleQuestionsStep(context);
        break;

      default:
        await _handleAssignUsersStep(context);
    }
  }

  void _handleGeneralSpecStep(BuildContext context) {
    if (generalQuestionSpecificationFormKey.currentState?.validate() ?? false) {
      incrementStepperIndex();
    } else {
      delightfulToast(
        message: "يرجى استكمال البيانات المطلوبة",
        context: context,
      );
    }
  }

  Future<void> _handleQuestionsStep(BuildContext context) async {
    if (!(questionListFormKey.currentState?.validate() ?? false)) return;

    final current = chosenType.length;
    final target = int.tryParse(numberOfQuestion.text) ?? 0;

    if (current != target) {
      delightfulToast(
        message: "يجب أن يتساوى عدد الأسئلة المختارة مع العدد المحدد",
        context: context,
      );
      return;
    }

    incrementStepperIndex();
  }

  Future<void> _handleAssignUsersStep(BuildContext context) async {
    final createNewTestCubit = context.read<CreateNewTestCubit>();
    if (createNewTestCubit.selectedUsersIds.isEmpty) {
      delightfulToast(message: "يرجى اختيار أحد الطلاب", context: context);
      return;
    }
    await initPostQuizCycle(
      context: context,
      programId: createNewTestCubit.programId,
    ).then((value) {
      if (!context.mounted) return;
      createNewTestCubit.assignUsersToQuiz(
        context: context,
        quizId: postQuizWithNewQuestionEntities?.data?.id ?? 0,
      );
    });
  }

  void submitQuestions(int programId) {
    for (int i = 0; i < questionController.length; i++) {
      final currentText = questionController[i].text;
      final currentLevel = difficultyLevel.elementAt(i);
      final currentType = chosenType.elementAt(i);
      if (currentText.isNotEmpty) {
        fillQuestionList(
          programId: programId,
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

  postQuizWithNewQuestion({
    required BuildContext context,
    required int programId,
  }) async {
    postQuestionLoader = true;
    emit(PostQuizWithNewQuestionLoadingState());
    final quizData = PostQuizWithNewQuestionTojson(
      deadline: deadlineController.text,
      numberOfQuestions: int.parse(numberOfQuestion.text),
      title: titleController.text,
      programId: programId,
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
        // incrementStepperIndex();
        emit(PostQuizWithNewQuestionSuccessState());
      },
    );
    questions = [];
    chosenType = [];
    log("Quiz Posted");
    clearQuestionControllers();
  }

  Future<void> initPostQuizCycle({
    required BuildContext context,
    required int programId,
  }) async {
    submitQuestions(programId);
    await postQuizWithNewQuestion(context: context, programId: programId);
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
