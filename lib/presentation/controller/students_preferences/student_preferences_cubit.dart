import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/entities/get_instructor_max_gender_age_entities.dart';
import 'package:eazifly/presentation/controller/students_preferences/student_preferences_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/instructor_max_gender_age/update_instructor_max_gender_age_to_json.dart';
import '../../../data/models/student_preferences_static_model/student_prefereces_static_model.dart';
import '../../../domain/use_cases/get_instructor_max_age_usecase.dart';
import '../../../domain/use_cases/update_instructor_max_gender_usecase.dart';

class StudentPreferencesCubit extends Cubit<StudentPreferencesState> {
  final GetInstructorMaxGenderAgeUseCase getInstructorMaxGenderAgeUseCase;
  final UpdateInstructorMaxGenderAgeUseCase updateInstructorMaxGenderAgeUseCase;

  StudentPreferencesCubit({
    required this.getInstructorMaxGenderAgeUseCase,
    required this.updateInstructorMaxGenderAgeUseCase,
  }) : super(StudentPreferencesInitial());

  List<TextEditingController> maleFromController = [];
  List<TextEditingController> maleToController = [];

  List<GenderInputModel> malePreferencesList = [];
  List<TextEditingController> femaleFromController = [];
  List<TextEditingController> femaleToController = [];

  List<GenderInputModel> femalePreferencesList = [];

  Future<void> getInstructorMaxGenderAge() async {
    emit(GetInstructorMaxGenderAgeLoadingState());

    final response = await getInstructorMaxGenderAgeUseCase.call(
      parameter: GetInstructorMaxGenderAgeParameters(
        instructorId: loginData?.id ?? 0,
      ),
    );

    response.fold(
      (failure) {
        emit(GetInstructorMaxGenderAgeErrorState(error: failure.message));
      },
      (data) {
        malePreferencesList.clear();
        femalePreferencesList.clear();

        if (data.data != null) {
          for (var item in data.data!) {
            if (item.gender?.toLowerCase() == 'male') {
              malePreferencesList.add(
                GenderInputModel(
                  from: TextEditingController(text: item.from ?? ''),
                  to: TextEditingController(text: item.to ?? ''),
                ),
              );
            } else if (item.gender?.toLowerCase() == 'female') {
              femalePreferencesList.add(
                GenderInputModel(
                  from: TextEditingController(text: item.from ?? ''),
                  to: TextEditingController(text: item.to ?? ''),
                ),
              );
            }
          }
        }

        if (malePreferencesList.isEmpty) {
          malePreferencesList.add(
            GenderInputModel(
              from: TextEditingController(),
              to: TextEditingController(),
            ),
          );
        }
        if (femalePreferencesList.isEmpty) {
          femalePreferencesList.add(
            GenderInputModel(
              from: TextEditingController(),
              to: TextEditingController(),
            ),
          );
        }

        emit(GetInstructorMaxGenderAgeSuccessState());
      },
    );
  }

  Future<void> updateInstructorMaxGenderAge() async {
    emit(UpdateInstructorMaxGenderAgeLoadingState());

    List<AgeRange> maleAges = malePreferencesList
        .where((item) => item.from.text.isNotEmpty && item.to.text.isNotEmpty)
        .map((item) => AgeRange(from: item.from.text, to: item.to.text))
        .toList();

    List<AgeRange> femaleAges = femalePreferencesList
        .where((item) => item.from.text.isNotEmpty && item.to.text.isNotEmpty)
        .map((item) => AgeRange(from: item.from.text, to: item.to.text))
        .toList();

    UpdateInstructorMaxGenderAgeToJson requestData =
        UpdateInstructorMaxGenderAgeToJson(
          instructorId: loginData?.id ?? 0,
          female: femaleAges,
          male: maleAges,
        );

    Either<Failure, GetInstructorMaxGenderAgeEntity> response =
        await updateInstructorMaxGenderAgeUseCase.call(
          parameter: UpdateInstructorMaxGenderAgeParameters(data: requestData),
        );

    response.fold(
      (failure) {
        emit(UpdateInstructorMaxGenderAgeErrorState(error: failure.message));
      },
      (data) {
        getInstructorMaxGenderAge();
        emit(UpdateInstructorMaxGenderAgeSuccessState());
      },
    );
  }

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
    malePreferencesList[index].from.dispose();
    malePreferencesList[index].to.dispose();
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
    femalePreferencesList[index].from.dispose();
    femalePreferencesList[index].to.dispose();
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
    for (var item in malePreferencesList) {
      item.from.dispose();
      item.to.dispose();
    }
    for (var item in femalePreferencesList) {
      item.from.dispose();
      item.to.dispose();
    }
    return super.close();
  }
}
