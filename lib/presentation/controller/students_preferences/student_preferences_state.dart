class StudentPreferencesState {}

class StudentPreferencesInitial extends StudentPreferencesState {}

class AddNewFromControllerState extends StudentPreferencesState {}

class AddNewToControllerState extends StudentPreferencesState {}

class RemoveSpecificToControllerState extends StudentPreferencesState {}

class RemoveSpecificFromControllerState extends StudentPreferencesState {}

class GetInstructorMaxGenderAgeLoadingState extends StudentPreferencesState {}

class GetInstructorMaxGenderAgeSuccessState extends StudentPreferencesState {}

class GetInstructorMaxGenderAgeErrorState extends StudentPreferencesState {
  final String error;

  GetInstructorMaxGenderAgeErrorState({required this.error});
}

class UpdateInstructorMaxGenderAgeLoadingState
    extends StudentPreferencesState {}

class UpdateInstructorMaxGenderAgeSuccessState
    extends StudentPreferencesState {}

class UpdateInstructorMaxGenderAgeErrorState extends StudentPreferencesState {
  final String error;

  UpdateInstructorMaxGenderAgeErrorState({required this.error});
}
