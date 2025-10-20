import '../../../domain/entities/general_entities/taps_entities/session_list_entities.dart';

abstract class HomePageState {}

class HomePageInitial extends HomePageState {}

class GetSessionsErrorState extends HomePageState {
  final String errorMessage;

  GetSessionsErrorState({required this.errorMessage});
}

class GetSessionsSuccessState extends HomePageState {
  final GeneralSessionsListEntity? getMySessionsEntities;

  GetSessionsSuccessState({required this.getMySessionsEntities});
}

class GetSessionsLoadingState extends HomePageState {}

// New pagination states
class GetSessionsLoadMoreState extends HomePageState {}

class GetSessionsLoadMoreErrorState extends HomePageState {
  final String errorMessage;

  GetSessionsLoadMoreErrorState({required this.errorMessage});
}

class GetQuestionsSuccessState extends HomePageState {}

//!  ################# Question States #################
class GetQuestionsErrorState extends HomePageState {
  final String errorMessage;

  GetQuestionsErrorState({required this.errorMessage});
}

class GetQuestionsLoadingState extends HomePageState {}

class GetProgramQuestionsSuccessState extends HomePageState {}

class GetProgramQuestionsErrorState extends HomePageState {
  final String errorMessage;

  GetProgramQuestionsErrorState({required this.errorMessage});
}

class GetProgramQuestionsLoadingState extends HomePageState {}

class UpdateFcmTokenSuccessState extends HomePageState {}

class UpdateFcmTokenErrorState extends HomePageState {
  final String errorMessage;

  UpdateFcmTokenErrorState({required this.errorMessage});
}

class UpdateFcmTokenLoadingState extends HomePageState {}

class CheckChatSuccessState extends HomePageState {}

class CheckChatErrorState extends HomePageState {
  final String errorMessage;

  CheckChatErrorState({required this.errorMessage});
}

class CheckChatLoadingState extends HomePageState {}

class ChangeSessionStatusToStartedSuccessState extends HomePageState {}

class ChangeSessionStatusToStartedLoadingState extends HomePageState {}

class ChangeSessionStatusToStartedErrorState extends HomePageState {
  final String errorMessage;

  ChangeSessionStatusToStartedErrorState(this.errorMessage);
}

class ChangeSessionStatusToMissedSuccessState extends HomePageState {}

class ChangeSessionStatusToMissedLoadingState extends HomePageState {}

class ChangeSessionStatusToMissedErrorState extends HomePageState {
  final String errorMessage;

  ChangeSessionStatusToMissedErrorState(this.errorMessage);
}

class ChangeSessionStatusToEndedSuccessState extends HomePageState {}

class ChangeSessionStatusToEndedLoadingState extends HomePageState {}

class ChangeSessionStatusToEndedErrorState extends HomePageState {
  final String errorMessage;

  ChangeSessionStatusToEndedErrorState(this.errorMessage);
}

class GetMeetingUrlSuccessState extends HomePageState {}

class GetMeetingUrlLoadingState extends HomePageState {}

class GetMeetingUrlErrorState extends HomePageState {
  final String errorMessage;

  GetMeetingUrlErrorState(this.errorMessage);
}


