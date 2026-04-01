abstract class ActivitiesState {}

class ActivitiesInitial extends ActivitiesState {}

// Get All Activity Folders States
class GetAllActivityFoldersLoadingState extends ActivitiesState {}

class GetAllActivityFoldersSuccessState extends ActivitiesState {}

class GetAllActivityFoldersErrorState extends ActivitiesState {
  final String error;
  GetAllActivityFoldersErrorState(this.error);
}

// Get Folder By Id States
class GetFolderByIdLoadingState extends ActivitiesState {}

class GetFolderByIdSuccessState extends ActivitiesState {}

class GetFolderByIdErrorState extends ActivitiesState {
  final String error;
  GetFolderByIdErrorState(this.error);
}

// Get All Activities States
class GetAllActivitiesLoadingState extends ActivitiesState {}

class GetAllActivitiesSuccessState extends ActivitiesState {}

class GetAllActivitiesErrorState extends ActivitiesState {
  final String error;
  GetAllActivitiesErrorState(this.error);
}

// Get Activity By Id States
class GetActivityByIdLoadingState extends ActivitiesState {}

class GetActivityByIdSuccessState extends ActivitiesState {}

class GetActivityByIdErrorState extends ActivitiesState {
  final String error;
  GetActivityByIdErrorState(this.error);
}

// Get Word Wall By Id States
class GetWordWallByIdLoadingState extends ActivitiesState {}

class GetWordWallByIdSuccessState extends ActivitiesState {}

class GetWordWallByIdErrorState extends ActivitiesState {
  final String error;
  GetWordWallByIdErrorState(this.error);
}

// Get All Word Wall States
class GetAllWordWallLoadingState extends ActivitiesState {}

class GetAllWordWallSuccessState extends ActivitiesState {}

class GetAllWordWallErrorState extends ActivitiesState {
  final String error;
  GetAllWordWallErrorState(this.error);
}
