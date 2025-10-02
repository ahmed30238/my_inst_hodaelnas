import 'package:eazifly/presentation/controller/students_preferences/student_preferences_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/student_preferences_static_model/student_prefereces_static_model.dart';

class StudentPreferencesCubit extends Cubit<StudentPreferencesState> {
  StudentPreferencesCubit() : super(StudentPreferencesInitial());

  List<TextEditingController> maleFromController = [];
  List<TextEditingController> maleToController = [];

  List<GenderInputModel> malePreferencesList = [];
  List<TextEditingController> femaleFromController = [];
  List<TextEditingController> femaleToController = [];

  List<GenderInputModel> femalePreferencesList = [];

  void fillMalePreferences(int preferencesCount) {
    maleFromController.add(TextEditingController());
    maleToController.add(TextEditingController());
    malePreferencesList = List.generate(
      preferencesCount,
      (index) => GenderInputModel(
        from: maleFromController[index],
        to: maleToController[index],
      ),
    );
  }

  void incrementMalePreferences() {
    malePreferencesList.add(
      GenderInputModel(
        from: TextEditingController(),
        to: TextEditingController(),
      ),
    );
    emit(AddNewFromControllerState());
  }

  void removeSpecificMaleItem(int index) {
    if (malePreferencesList.length == 1) return;
    malePreferencesList.removeAt(index);
    emit(RemoveSpecificToControllerState());
  }

  void fillFemalePreferences(int preferencesCount) {
    femaleToController.add(TextEditingController());
    femaleFromController.add(TextEditingController());
    femalePreferencesList = List.generate(
      preferencesCount,
      (index) => GenderInputModel(
        from: femaleFromController[index],
        to: femaleToController[index],
      ),
    );
  }

  void incrementFemalePreferences() {
    femalePreferencesList.add(
      GenderInputModel(
        from: TextEditingController(),
        to: TextEditingController(),
      ),
    );
    emit(AddNewFromControllerState());
  }

  void removeSpecificFemaleItem(int index) {
    if (femalePreferencesList.length == 1) return;
    femalePreferencesList.removeAt(index);
    emit(RemoveSpecificToControllerState());
  }

  @override
  Future<void> close() {
    for (var controller in maleToController) {
      controller.dispose();
    }
    for (var controller in maleFromController) {
      controller.dispose();
    }
    for (var controller in femaleToController) {
      controller.dispose();
    }
    for (var controller in femaleFromController) {
      controller.dispose();
    }
    return super.close();
  }
}
