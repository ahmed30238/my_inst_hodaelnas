import 'package:eazifly/core/enums/question_difficulity_enum.dart';
import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/domain/entities/post_quiz_entities.dart';
import 'package:eazifly/domain/entities/regenerate_quiz_entities.dart';
import 'package:eazifly/domain/use_cases/post_quiz_usecase.dart';
import 'package:eazifly/domain/use_cases/regenerate_quiz_usecase.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/publish_test/publish_test_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/quiz_specification.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/first_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateNewTestCubit extends Cubit<CreateNewTestState> {
  CreateNewTestCubit({
    required this.postQuizUsecase,
    required this.regenerateQuizUsecase,
  }) : super(CreateNewTestInitial());
  static CreateNewTestCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 1;
  void changeStepperIndex(int index) {
    stepperIndex = index;
    emit(ChangeStepperInexState());
  }

  GlobalKey<FormState> questionsSpecificationsForm = GlobalKey<FormState>();
  TextEditingController numberOfQuestionController = TextEditingController();
  TextEditingController quizFinalDegreeController = TextEditingController();
  TextEditingController deadLineController = TextEditingController();
  TextEditingController programTitleConrtoller = TextEditingController();
  TextEditingController quizTitleController = TextEditingController();

  int hardAverageIndex = 0;
  void changeHardAverageIndex(int index) {
    hardAverageIndex = index;
    emit(ChangeHardAverageInexState());
  }

  void incrementStepperIndex() {
    stepperIndex++;
    emit(IncrementStepperInexState());
  }

  void decrementStepperIndex() {
    stepperIndex--;
    emit(DecrementStepperInexState());
  }

  int solIndex = 0;

  void changeIndex(int index) {
    solIndex = index;
    emit(ChangeIndexState());
  }

  int trueFalseIndex = 0;

  void changeTrueFalseIndex(int index) {
    trueFalseIndex = index;
    emit(ChangeTrueFalseIndexState());
  }

  List<Widget> screens = [
    const SizedBox(),
    const CreateTestFromQuestionBankBody(),
    const FirstScreen(),
    const PublishTest(),
  ];
  List<String> trueFalseQ = [
    "صح",
    "خطأ",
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

  //! ###################### API #######################

  int? programId;
  String? programTitle;
  String updateProgramTitle(String title) {
    programTitleConrtoller.text = title;
    return programTitle = title;
  }

  //! ################# postQuiz ################
  PostQuizEntities? postQuizEntities;
  PostQuizUsecase postQuizUsecase;
  bool postQuizLoader = false;
  Future<void> postQuiz() async {
    // if (questionsSpecificationsForm.currentState!.validate()) {
    postQuizLoader = true;
    emit(PostQuizLoadingState());
    PostQuizDataToJson data = PostQuizDataToJson(
      deadline: deadLineController.text,
      level: QuestionDifficulityEnum.values[hardAverageIndex].requestValue,
      title: quizTitleController.text,
      numberOfQuestions: int.parse(numberOfQuestionController.text),
      programId: programId ?? -1,
      // questions: [1, 2],
    );
    var res = await postQuizUsecase.call(
      parameter: PostQuizParameters(
        data: data,
      ),
    );
    res.fold(
      (l) {
        emit(PostQuizErrorState(errorMessage: l.message));
      },
      (r) {
        postQuizEntities = r;
        postQuizLoader = false;
        emit(PostQuizSuccessState());
      },
    );
    // }
  }

  //! ##################### regenerate Quiz #########################
  RegenerateQuizEntities? regenerateQuizEntities;
  RegenerateQuizUsecase regenerateQuizUsecase;
  bool regenerateQuizLoader = false;
  Future<void> regenerateQuiz() async {
    regenerateQuizLoader = true;
    emit(RegenerateQuizLoadingState());
    var res = await regenerateQuizUsecase.call(
        parameter:
            RegenerateQuizParamter(quizId: postQuizEntities?.data?.id ?? -1));
    res.fold(
      (l) {
        regenerateQuizLoader = false;
        emit(RegenerateQuizErrorState(errorMessage: l.message));
      },
      (r) {
        regenerateQuizEntities = r;
        regenerateQuizLoader = false;
        emit(RegenerateQuizSuccessState());
      },
    );
  }

  clearControllers() {
    numberOfQuestionController.clear();
    programTitleConrtoller.clear();
    quizFinalDegreeController.clear();
    deadLineController.clear();
  }
  //! ################ close cubit ###################

  @override
  Future<void> close() {
    numberOfQuestionController.dispose();
    programTitleConrtoller.dispose();
    quizFinalDegreeController.dispose();
    deadLineController.dispose();
    return super.close();
  }
}
