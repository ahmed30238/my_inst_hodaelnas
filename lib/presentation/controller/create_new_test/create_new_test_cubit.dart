import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/domain/entities/post_quiz_entities.dart';
import 'package:eazifly/domain/use_cases/post_quiz_usecase.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/create_test_from_qbank.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/publish_test/publish_test_screen.dart';
import 'package:eazifly/presentation/view/question_bank/first_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateNewTestCubit extends Cubit<CreateNewTestState> {
  CreateNewTestCubit({required this.postQuizUsecase})
      : super(CreateNewTestInitial());
  static CreateNewTestCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 1;
  void changeStepperIndex(int index) {
    stepperIndex = index;
    emit(ChangeStepperInexState());
  }

  TextEditingController numberOfQuestionController = TextEditingController();

  TextEditingController quizFinalDegreeController = TextEditingController();
  TextEditingController deadLineController = TextEditingController();
  TextEditingController programTitleConrtoller = TextEditingController();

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

  List<String> hardAverageEn = [
    "very_easy",
    "easy",
    "medium",
    "hard",
    "very_hard",
  ];

  PostQuizEntities? postQuizEntities;
  PostQuizUsecase postQuizUsecase;
  bool postQuizLoader = false;
  void postQuiz() async {
    postQuizLoader = true;
    emit(PostQuizLoadingState());
    PostQuizDataToJson data = PostQuizDataToJson(
      level: hardAverageEn[hardAverageIndex],
      numberOfQuestions: int.parse(numberOfQuestionController.text),
      programId: programId ?? -1,
      questions: [1, 2],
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
