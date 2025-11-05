import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:eazifly/core/enums/chat_types.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/chat_model/get_messages_model.dart';
import 'package:eazifly/data/models/chat_model/get_old_chats_model.dart';
import 'package:eazifly/data/models/chat_model/send_messages_tojson.dart';
import 'package:eazifly/domain/entities/get_messages_entities.dart';
import 'package:eazifly/domain/entities/get_old_chats_entities.dart';
import 'package:eazifly/domain/entities/send_messages_entities.dart';
import 'package:eazifly/domain/use_cases/get_messages_usecase.dart';
import 'package:eazifly/domain/use_cases/get_old_chats_usecase.dart';
import 'package:eazifly/domain/use_cases/send_messages_usecase.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import '../../../core/enums/chat_participants_enum.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit({
    required this.getMessagesUseCase,
    // required this.getMyStudentsUseCase,
    required this.sendMessagesUsecase,
    required this.getOldChatsUsecase,
  }) : super(ChatsInitial());

  static ChatsCubit get(BuildContext context) => BlocProvider.of(context);
  bool isMessageNotEmpty = false;

  void initMessageListener() {
    messageController.addListener(() {
      final isNotEmpty = messageController.text.isNotEmpty;
      if (isNotEmpty != isMessageNotEmpty) {
        isMessageNotEmpty = isNotEmpty;
        emit(MessageTextChanged());
      }
    });
  }

  TabController? controller;
  TextEditingController messageController = TextEditingController();

  void initController(TickerProvider vsync) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(() {
        if (controller!.indexIsChanging) {
          switch (controller?.index) {
            case 0:
              usersList();
              break;
            case 1:
              log("soon");
              break;
            case 2:
              clientChatList();
              break;
          }
          emit(ChangeTapbarState());
        }
      });
  }

  var tabs = ["الطلاب", "المجموعات", "خدمة العملاء"];

  late AudioRecorder audioRecord;
  late AudioPlayer audioPlayer;
  bool isRecording = false;
  bool isPlaying = false;
  String recordPath = "";

  initializeRecordVars() {
    audioPlayer = AudioPlayer();
    audioRecord = AudioRecorder();

    // Listen to player state changes
    audioPlayer.playerStateStream.listen((PlayerState state) {
      if (state.processingState == ProcessingState.completed) {
        isPlaying = false;
        emit(StopPlayingRecordState());
      }
    });
  }

  Future<String> getRecordPath() async {
    final directory = await getApplicationDocumentsDirectory();
    return '${directory.path}/recording.wav';
  }

  Future<void> startRecording() async {
    recordPath = await getRecordPath(); // تم إضافة تحديث recordPath

    if (await audioRecord.hasPermission()) {
      await audioRecord.start(
        const RecordConfig(
          encoder: AudioEncoder.wav, // تحديد نوع الترميز
          androidConfig: AndroidRecordConfig(
            audioSource: AndroidAudioSource.mic,
          ),
        ),
        path: recordPath,
      );
      isRecording = true;
      emit(StartRecordState());
    }
  }

  Future<void> stopRecording() async {
    String? path = await audioRecord.stop(); // تم إلغاء التعليق
    isRecording = false;
    if (path != null) {
      recordPath = path; // تم إلغاء التعليق وإضافة null check
    }
    emit(StopRecordState());
  }

  Future<void> playAudio() async {
    if (recordPath.isNotEmpty && File(recordPath).existsSync()) {
      try {
        await audioPlayer.setFilePath(
          recordPath,
        ); // استخدام setFilePath بدلاً من play
        await audioPlayer.play();
        isPlaying = true;
        emit(PlayRecordState());
      } catch (e) {
        log('Error playing audio: $e');
        isPlaying = false;
      }
    } else {
      isPlaying = false;
      log('No recording found to play');
    }
  }

  Future<void> stopAudio() async {
    if (isPlaying) {
      await audioPlayer.pause();
      isPlaying = false;
      emit(StopPlayingRecordState());
    }
  }

  //! ###################### API #######################
  GetOldChatsEntities? getOldChatsEntities;
  GetOldChatsUsecase getOldChatsUsecase;
  bool getOldChatsLoader = false;

  Future<void> getOldChats({ChatTypes? specificChatType}) async {
    String chatType;

    if (specificChatType != null) {
      chatType = specificChatType.type;
    } else {
      switch (controller?.index) {
        case 0:
          chatType = ChatTypes.private.type;
          break;
        case 1:
          chatType = "";
          break;
        case 2:
          chatType = ChatTypes.group.type;
          break;
        default:
          chatType = ChatTypes.private.type;
          break;
      }
    }
    getOldChatsLoader = true;
    log("started");
    emit(GetOldChatsLoadingState());
    final result = await getOldChatsUsecase.call(
      parameter: GetOldChatsParameter(type: "instructor", chatType: chatType),
    );
    result.fold(
      (l) {
        log("left");
        getOldChatsLoader = false;
        emit(GetOldChatsErrorState(errorMessage: l.message));
      },
      (r) {
        log("right");
        getOldChatsLoader = false;
        getOldChatsEntities = r;
        usersList();
        clientChatList();
        emit(GetOldChatsSuccessState());
      },
    );
  }

  GetMessagesEntities? getMessagesEntities;
  GetMessagesUsecase getMessagesUseCase;
  int _offset = 0;
  final int _limit = 20;
  bool hasMore = true;
  bool _isFetching = false;

  final ScrollController _scrollController = ScrollController();

  ScrollController get scrollController => _scrollController;
  final ScrollController _studentScrollController = ScrollController();

  ScrollController get studentScrollController => _studentScrollController;

  //
  void initScrollController(String chatId) {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        getMessages(chatId: chatId);
      }
    });
  }

  Future<void> getMessages({
    bool isInitial = false,
    required String chatId,
    bool showLoader = true,
  }) async {
    if (_isFetching || !hasMore) return;

    _isFetching = true;

    if (isInitial) {
      if (showLoader) emit(GetMesssagesLoadingState());
      uiMessages.clear();
      // messages?.clear();
      _offset = 0;
      hasMore = true;
    }

    final result = await getMessagesUseCase.call(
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
              .map((e) => MessageUIModel(message: e))
              .toList();
          emit(GetMesssagesSuccesState(uiMessages: uiMessages));
        } else {
          final newUiMessages =
              r.data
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

  File? image;

  Future<void> pickImageFromTheGallery() async {
    final response = await pickImageFromGallery();
    if (response != null) {
      image = File(response.path);
    }
    emit(PickImageFromGallerySuccessState());
  }

  SendMessagesEntities? sendMessagesEntities;
  SendMessagesUsecase sendMessagesUsecase;
  List<MessageUIModel> uiMessages = [];

  // List<GetMessagesDatumModel>? messages = [];

  Future<void> sendMessages({
    int? userId,
    // required String receiverId,
    required BuildContext context,
  }) async {
    if (isRecording) {
      await stopRecording();
    }

    String? imagePath;
    String currentRecordPath = recordPath;
    String messageType = "text";

    if (image != null) {
      final File file = image!;
      if (!await file.exists()) {
        throw Exception('Profile image file does not exist');
      }
      imagePath = file.path;
      messageType = "image";
    } else if (currentRecordPath.isNotEmpty) {
      messageType = "voice_message";
    }
    if (loginData?.id.toString() == currentStudent?.id.toString()) {
      log("same id");
      return;
    }

    final String textToSend = messageController.text;
    bool isClient = controller?.index == 2;
    messageController.clear();

    final tempMessage = SendMessagesTojson(
      message: textToSend,
      senderId: loginData?.id.toString() ?? "",
      senderType: ChatParticipantEnum.instructor.title,
      receiverId: isClient
          ? null
          : userId != null
          ? userId.toString()
          : currentStudent?.id.toString() ?? "0",
      receiverType: isClient ? null : ChatParticipantEnum.user.title,
      createdAt: DateTime.now().toIso8601String(),
      file: imagePath ?? currentRecordPath,
      type: isClient ? "group" : null,
      chatId: isClient ? groupChatId ?? "" : "",
    );

    uiMessages.insert(
      0,
      MessageUIModel(
        message: GetMessagesDatumModel.fromJson(tempMessage.toJson()),
        isSending: true,
        messageType: messageType,
      ),
    );
    image = null;
    recordPath = "";

    emit(SendMesssagesLoadingState());
    final result = await sendMessagesUsecase.call(
      parameter: SendMessagesParameters(data: tempMessage),
    );

    result.fold(
      (l) {
        final failed = uiMessages[0].copyWith(isSending: false, isFailed: true);
        uiMessages[0] = failed;
        emit(SendMessagesErrorState(errorMessage: l.message));
      },
      (r) {
        if (r.data != null) {
          final serverMessage = GetMessagesDatumModel.fromJson(
            r.data!.toJson(),
          );
          uiMessages[0] = MessageUIModel(message: serverMessage);
        } else {
          uiMessages[0] = uiMessages[0].copyWith(isSending: false);
        }
        sendMessagesEntities = r;
        emit(SendMesssagesSuccesState());
      },
    );
  }

  // GetMyStudentsUseCase getMyStudentsUseCase;
  // GetMyStudentsEntity? studentsEntities;
  // List<bool> checkChatLoader = [];

  // void fillCheckChatLoader() {
  //   checkChatLoader = List.filled(studentsEntities?.data?.length ?? 0, false);
  // }

  // void toggleCheckChatLoader(int index) {
  //   checkChatLoader[index] = true;
  //   emit(ShowCheckChatLoader());
  // }

  // List<StudentModel>students = [];
  // Future<void> getMyStudents() async {
  //   checkChatLoader = [];
  //   emit(GetMyStudentsLoadingState());
  //   var res = await getMyStudentsUseCase.call(
  //     parameter: GetMyStudentsParameters(currentPage: , perPage: ),
  //   );
  //   res.fold(
  //     (l) {
  //       emit(GetMyStudentsErrorState(errorMessage: l.message));
  //     },
  //     (r) {
  //       log("studentsFilled");
  //       studentsEntities = r;
  //       fillCheckChatLoader();
  //       emit(GetMyStudentsSuccessState());
  //     },
  //   );
  // }

  String? groupChatId;

  void fillCurrentGroupChatId(String value) {
    groupChatId = value;
    log("$groupChatId");
  }

  // this is a variable to use in the dm screen to get student(user) data
  // filled when the user click on the student item in the chat screen
  GetOldChatsParticipantModel? currentStudent;

  void clearCurrentStudent() {
    currentStudent = null;
  }

  void fillCurrentStudent(
    int chatId, {
    String? name,
    String? image,
    String? id,
    String? type,
  }) async {
    // عشان انا معتمد علي ال
    // old chats
    // في اني بملا بيانات الطالب والطالب اساسا بيتضاف لل
    // old chats
    // بعد ما بعمل
    // check chats
    // بالتالي لازم ارجع استدعي
    // old chats
    // عشان البيانات تتحدث
    await getOldChats(specificChatType: ChatTypes.private);
    if (getOldChatsEntities == null) {}
    final chat = getOldChatsEntities?.data?.firstWhere(
      (element) => element.id == chatId && element.type == "private",
      orElse: () => GetOldChatsDatumModel(),
    );

    if (chat != null &&
        chat.participant2 != null &&
        chat.participant1 != null) {
      if (chat.participant1?.type == ChatParticipantEnum.user.title) {
        currentStudent = chat.participant1;
      } else {
        currentStudent = chat.participant2;
      }

      log("img is ${currentStudent?.image} name ${currentStudent?.name}");
      log("chatId is $chatId");
      log("chat type is ${chat.type}");
    } else {
      currentStudent = GetOldChatsParticipantModel.fromJson({
        "image": image,
        "name": name,
        "id": id,
        "type": type,
      });

      log("No private chat found with id $chatId");
    }
  }

  bool isClientParticipant(GetOldChatsDatumEntities element) {
    return element.participant1?.type == ChatParticipantEnum.client.title ||
        element.participant2?.type == ChatParticipantEnum.client.title;
  }

  List<GetOldChatsDatumEntities> clientsList = [];

  void clientChatList() {
    log("this is client list");
    clientsList = [];
    clientsList.addAll(
      getOldChatsEntities?.data?.where((element) {
            return element.type == ChatTypes.group.type ||
                isClientParticipant(element);
          }) ??
          [],
    );
    log("this is client list filled");
  }

  bool isUserParticipant(GetOldChatsDatumEntities element) {
    return element.participant1?.type == ChatParticipantEnum.user.title ||
        element.participant2?.type == ChatParticipantEnum.user.title;
  }

  List<GetOldChatsDatumEntities> userList = [];

  void usersList() {
    log("this is instructor list");
    userList = [];
    userList.addAll(
      getOldChatsEntities?.data?.where((element) {
            return element.type == ChatTypes.private.type &&
                isUserParticipant(element);
          }) ??
          [],
    );
    log("this is instructor list filled");
  }

  int stdIndex = 0;

  void changeStudentIndex() {}

  @override
  Future<void> close() {
    controller?.index = 0;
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
  final String? messageType;

  MessageUIModel({
    required this.message,
    this.isSending = false,
    this.isFailed = false,
    this.messageType,
  });

  MessageUIModel copyWith({
    GetMessagesDatumModel? message,
    bool? isSending,
    bool? isFailed,
    String? messageType,
  }) {
    return MessageUIModel(
      message: message ?? this.message,
      isSending: isSending ?? this.isSending,
      isFailed: isFailed ?? this.isFailed,
      messageType: messageType ?? this.messageType,
    );
  }
}
