import 'package:eazifly/presentation/controller/create_new_delivery/createnewdelivery_state.dart';
import 'package:eazifly/presentation/view/create_new_delivery/widgets/chosen_program_for_exam_body.dart';
import 'package:eazifly/presentation/view/create_new_delivery/widgets/chosen_studets_for_exam_body.dart';
import 'package:eazifly/presentation/view/create_new_delivery/widgets/filling_data_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatenewdeliveryCubit extends Cubit<CreatenewdeliveryState> {
  CreatenewdeliveryCubit() : super(CreatenewdeliveryInitial());
  static CreatenewdeliveryCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 0;
  void changeStepperIndex(int index) {
    stepperIndex = index;
    emit(ChangeStepperInexState());
  }

  void incrementStepperIndex() {
    stepperIndex++;
    emit(IncrementStepperInexState());
  }

  void decrementStepperIndex() {
    stepperIndex--;
    emit(DecrementStepperInexState());
  }

  var testScreens = [
    const ChosenProgramForExamBody(),
    const FillingDataBody(),
    const ChosenStudentsForExamBody(),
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


