abstract class ChatsState {}

class ChatsInitial extends ChatsState {}

class ChangeTapbarState extends ChatsState {}

class GetGalleryImagesState extends ChatsState {}

class RecordState extends ChatsState {}

class RecordSecondState extends ChatsState {}

class RecordThirdState extends ChatsState {}

class StartRecordState extends ChatsState {}

class StopRecordState extends ChatsState {}

class StopPlayingRecordState extends ChatsState {}

class PlayRecordState extends ChatsState {}
class GetMesssagesSuccesState extends ChatsState {}

class GetMesssagesLoadingState extends ChatsState {}

class GetMessagesErrorState extends ChatsState {
  final String errorMessage;

  GetMessagesErrorState({required this.errorMessage});
}
class SendMesssagesSuccesState extends ChatsState {}

class SendMesssagesLoadingState extends ChatsState {}

class SendMessagesErrorState extends ChatsState {
  final String errorMessage;

  SendMessagesErrorState({required this.errorMessage});
}
class GetMyStudentsSuccessState extends ChatsState {}

class GetMyStudentsLoadingState extends ChatsState {}

class GetMyStudentsErrorState extends ChatsState {
  final String errorMessage;

  GetMyStudentsErrorState({required this.errorMessage});
}
