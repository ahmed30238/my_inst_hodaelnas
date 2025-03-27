import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateTestFromBeginningCubit extends Cubit<CreatetestfrombeginningState> {
  CreateTestFromBeginningCubit() : super(CreatetestfrombeginningInitial());
  static CreateTestFromBeginningCubit get(context) => BlocProvider.of(context);

  List<String> chosenType = [];
  List<String> difficultyLevel = [];

  int qTypeIndex = 0;
  void changeQTypeIndex(int index) {
    qTypeIndex = index;
    emit(ChangeIndexState());
  }

  int difficultyRateIndex = 0;
  void changeDifficultyRateIndex(int index) {
    difficultyRateIndex = index;
    emit(ChangeDifficultyRateIndexState());
  }
}
