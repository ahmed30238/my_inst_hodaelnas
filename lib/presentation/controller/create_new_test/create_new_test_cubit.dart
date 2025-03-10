import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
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

  void incrementStepperIndex(int index) {
    stepperIndex++;
    emit(IncrementStepperInexState());
  }
}
