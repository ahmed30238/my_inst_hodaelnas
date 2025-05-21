import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/chat_model/get_messages_model.dart';
import 'package:eazifly/data/models/chat_model/send_messages_tojson.dart';
import 'package:eazifly/data/models/home/get_my_students_model/get_my_students_model.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/domain/entities/get_messages_entities.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/get_old_chats_entities.dart';
import 'package:eazifly/domain/entities/send_messages_entities.dart';
import 'package:eazifly/domain/use_cases/get_messages_usecase.dart';
import 'package:eazifly/domain/use_cases/get_my_students.dart';
import 'package:eazifly/domain/use_cases/get_old_chats_usecase.dart';
import 'package:eazifly/domain/use_cases/send_messages_usecase.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit({
    required this.getMessagesUsecase,
    required this.getMyStudentsUsecase,
    required this.sendMessagesUsecase,
    required this.getOldChatsUsecase,
  }) : super(ChatsInitial());

  static ChatsCubit get(BuildContext context) => BlocProvider.of(context);
  TabController? controller;
  TextEditingController messageController = TextEditingController();
  void initController(TickerProvider vsync) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(
        () {
          if (controller!.indexIsChanging) {
            emit(ChangeTapbarState());
          }
        },
      );
  }

  List<File> images = [];
  Future<void> pickImages() async {
    final response = await pickMultiImageFromGallery();
    if (response != null) {
      images = List.from(response.map((e) => File(e.path)));
    }
    emit(GetGalleryImagesState());
  }

  var tabs = [
    "الطلاب",
    "المجموعات",
    "خدمة العملاء",
  ];

  late AudioRecorder audioRecord;
  late AudioPlayer audioPlayer;
  bool isRecording = false;
  bool isPlaying = false;
  String recordPath = "";
  initializeRecordVars() {
    audioPlayer = AudioPlayer();
    audioRecord = AudioRecorder();
    audioPlayer.playerStateStream.listen(
      (event) {
        if (event.processingState == ProcessingState.completed) {
          isPlaying = false;
          emit(StopPlayingRecordState());
        }
      },
    );
  }

  Future<String> getRecordPath() async {
    final directory = await getApplicationDocumentsDirectory();
    return '${directory.path}/recording.wav';
  }

  Future<void> startRecording() async {
    String recordPath = await getRecordPath();
    if (await audioRecord.hasPermission()) {
      await audioRecord.start(
        const RecordConfig(
            androidConfig: AndroidRecordConfig(
          audioSource: AndroidAudioSource.mic,
        )),
        path: recordPath,
      );
      isRecording = true;
      emit(StartRecordState());
    }
  }

  Future<void> stopRecording() async {
    String? path = await audioRecord.stop();
    isRecording = false;
    recordPath = path!;
    emit(StopRecordState());
  }

  Future<void> playAudio() async {
    if (recordPath != "") {
      audioPlayer.setFilePath(recordPath);
      await audioPlayer.play();
      isPlaying = true;
      emit(PlayRecordState());
    } else {
      isPlaying = false;
    }
  }

  Future<void> stopAudio() async {
    if (recordPath != "") {
      audioPlayer.setFilePath(recordPath);
      await audioPlayer.pause();
      isPlaying = false;
      emit(StopPlayingRecordState());
    }
  }

//! ###################### API #######################
  GetOldChatsEntities? getOldChatsEntities;
  GetOldChatsUsecase getOldChatsUsecase;
  getOldChats() async {
    emit(GetOldChatsLoadingState());
    final result = await getOldChatsUsecase.call(
      parameter: GetOldChatsParameter(
        type: "instructor",
      ),
    );
    result.fold(
      (l) {
        emit(GetOldChatsErrorState(errorMessage: l.message));
      },
      (r) {
        getOldChatsEntities = r;
        emit(GetOldChatsSuccessState());
      },
    );
  }

  GetMessagesEntities? getMessagesEntities;
  GetMessagesUsecase getMessagesUsecase;
  int _offset = 0;
  final int _limit = 20;
  bool hasMore = true;
  bool _isFetching = false;

  final ScrollController _scrollController = ScrollController();
  ScrollController get scrollController => _scrollController;
  //
  void initScorllController(String chatId) {
    _scrollController.addListener(
      () {
        if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100) {
          getMessages(chatId: chatId);
        }
      },
    );
  }

  // Stream للتعامل مع الإشعارات الجديدة
//   final StreamController<List<MessageUIModel>> _messagesStreamController =
//       StreamController<List<MessageUIModel>>.broadcast();
//   Stream<List<MessageUIModel>> get messagesStream =>
//       _messagesStreamController.stream;

// // دالة لتحديث Stream كلما تغيرت الرسائل
//   void _updateMessagesStream() {
//     if (!_messagesStreamController.isClosed) {
//       _messagesStreamController.add(List.from(uiMessages));
//     }
//   }

  Future<void> getMessages(
      {bool isInitial = false,
      required String chatId,
      bool showLoader = true}) async {
    if (_isFetching || !hasMore) return;

    _isFetching = true;

    if (isInitial) {
      if (showLoader) emit(GetMesssagesLoadingState());
      uiMessages.clear();
      // messages?.clear();
      _offset = 0;
      hasMore = true;
    }

    final result = await getMessagesUsecase.call(
      parameter: GetMessagesParameters(
        chatId: int.parse(chatId),
        offset: _offset,
      ),
    );

    result.fold(
      (l) {
        emit(GetMessagesErrorState(errorMessage: l.message));
      },
      (r) {
        getMessagesEntities = r;
        final newMessages = r.data ?? [];

        if (isInitial) {
          log("is init");
          uiMessages.clear();
          uiMessages = newMessages
              .map(
                (e) => MessageUIModel(message: e),
              )
              .toList();
          emit(GetMesssagesSuccesState(uiMessages: uiMessages));
        } else {
          final newUiMessages = r.data
                  ?.map((message) => MessageUIModel(message: message))
                  .toList() ??
              [];

          uiMessages.addAll(newUiMessages);
          // messages?.addAll(newMessages);
        }

        _offset += newMessages.length;
        hasMore = newMessages.length == _limit;

        emit(GetMesssagesSuccesState(uiMessages: uiMessages));
        // emit(GetUiMesssagesSuccesState(uiMessages: uiMessages));
        // _updateMessagesStream();
      },
    );

    _isFetching = false;
  }

  SendMessagesEntities? sendMessagesEntities;
  SendMessagesUsecase sendMessagesUsecase;
  List<MessageUIModel> uiMessages = [];

  // List<GetMessagesDatumModel>? messages = [];

  Future<void> sendMessages() async {
    late LoginDataModel loginData;
    loginData = LoginDataModel.fromJson(
      jsonDecode(GetStorage().read(StorageEnum.loginModel.name)),
    );

    final String textToSend = messageController.text;
    messageController.clear();

    // 1. أنشئ رسالة مؤقتة
    final tempMessage = SendMessagesTojson(
      message: textToSend,
      senderId: loginData.id.toString(),
      senderType: "Instructor",
      receiverId: currentStudent?.id.toString() ?? "",
      receiverType: "User",
      // createdAt: DateTime.now().toIso8601String(),
    );

    // 2. ضفها للواجهة كـ isSending
    uiMessages.insert(
      0,
      MessageUIModel(
        message: GetMessagesDatumModel.fromJson(tempMessage.toJson()),
        isSending: true,
      ),
    );
    emit(GetUiMesssagesSuccesState(uiMessages: uiMessages)); // عرض فوري

    emit(SendMesssagesLoadingState());
    log("message");
    final result = await sendMessagesUsecase.call(
      parameter: SendMessagesParameters(
        data: SendMessagesTojson(
          message: textToSend,
          receiverId: currentStudent?.id.toString() ?? "",
          receiverType: "User",
          senderType: "Instructor",
          senderId: loginData.id.toString(),
        ),
      ),
    );
    log("$result");

    result.fold(
      (l) {
        // فشل في الإرسال
        final failed = uiMessages[0].copyWith(
          isSending: false,
          isFailed: true,
        );
        uiMessages[0] = failed;

        emit(SendMessagesErrorState(errorMessage: l.message));
        // emit(GetUiMesssagesSuccesState(uiMessages: uiMessages));
      },
      (r) {
        // نجح الإرسال، استبدل الرسالة المؤقتة باللي جاية من السيرفر
        if (r.data != null) {
          final serverMessage =
              GetMessagesDatumModel.fromJson(r.data!.toJson());
          uiMessages[0] = MessageUIModel(message: serverMessage);
        } else {
          uiMessages[0] = uiMessages[0].copyWith(isSending: false);
        }
        sendMessagesEntities = r;
        emit(SendMesssagesSuccesState());
        // emit(GetUiMesssagesSuccesState(uiMessages: uiMessages));
        // _updateMessagesStream(); // تحديث الـ Stream
      },
    );
  }

  GetMyStudentsUsecase getMyStudentsUsecase;
  GetMyStudentsEntities? studentsEntities;
  // List<StudentModel>students = [];
  void getMyStudents() async {
    emit(GetMyStudentsLoadingState());
    var res = await getMyStudentsUsecase.call(parameter: NoParameter());
    res.fold(
      (l) {
        emit(GetMyStudentsErrorState(errorMessage: l.message));
      },
      (r) {
        log("studentsFilled");
        studentsEntities = r;
        emit(GetMyStudentsSuccessState());
      },
    );
  }

  // this is a variable to use in the dm screen to get student(user) data
  // filled when the user click on the student item in the chat screen
  StudentModel? currentStudent;
  fillCurrentStudent(int index) {
    currentStudent = studentsEntities?.data?[index].student;
  }

  @override
  Future<void> close() {
    // _messagesStreamController.close();
    audioPlayer.dispose();
    audioRecord.dispose();
    controller?.dispose();
    messageController.dispose();
    return super.close();
  }
}

class MessageUIModel {
  final GetMessagesDatumModel message;
  final bool isSending;
  final bool isFailed;

  MessageUIModel({
    required this.message,
    this.isSending = false,
    this.isFailed = false,
  });

  MessageUIModel copyWith({
    GetMessagesDatumModel? message,
    bool? isSending,
    bool? isFailed,
  }) {
    return MessageUIModel(
      message: message ?? this.message,
      isSending: isSending ?? this.isSending,
      isFailed: isFailed ?? this.isFailed,
    );
  }
}
