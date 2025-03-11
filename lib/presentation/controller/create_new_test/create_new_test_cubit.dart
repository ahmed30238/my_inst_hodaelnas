import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/create_test_from_qbank.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/publish_test/publish_test_screen.dart';
import 'package:eazifly/presentation/view/question_bank/view/widget/first_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateNewTestCubit extends Cubit<CreateNewTestState> {
  CreateNewTestCubit() : super(CreateNewTestInitial());
  static CreateNewTestCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 1;
  void changeStepperIndex(int index) {
    stepperIndex = index;
    emit(ChangeStepperInexState());
  }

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
    const CreateTestFromQuestionBankBody(programs: ["1", "2", "3"]),
    const FirstScreen(),
    const PublishTest(),
    // const SizedBox(),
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
}
