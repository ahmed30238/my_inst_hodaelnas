import 'dart:developer';
import 'dart:io';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/chat_model/get_messages_model.dart';
import 'package:eazifly/data/models/chat_model/send_messages_tojson.dart';
import 'package:eazifly/domain/entities/get_messages_entities.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/send_messages_entities.dart';
import 'package:eazifly/domain/use_cases/get_messages_usecase.dart';
import 'package:eazifly/domain/use_cases/get_my_students.dart';
import 'package:eazifly/domain/use_cases/send_messages_usecase.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit({
    required this.getMessagesUsecase,
    required this.getMyStudentsUsecase,
    required this.sendMessagesUsecase,
  }) : super(ChatsInitial());

  static ChatsCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  void initController(TickerProvider vsync) {
    controller = TabController(length: tabs.length, vsync: vsync)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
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
  GetMessagesEntities? getMessagesEntities;
  GetMessagesUsecase getMessagesUsecase;
  List<GetMessagesDatumModel>? messages = [];

  getMessages() async {
    emit(GetMesssagesLoadingState());
    final result = await getMessagesUsecase.call(
      parameter: GetMessagesParameters(chatId: 1, offset: 0),
    );
    result.fold(
      (l) {
        emit(GetMessagesErrorState(
          errorMessage: l.message,
        ));
      },
      (r) {
        getMessagesEntities = r;
        messages = r.data;
        emit(GetMesssagesSuccesState());
      },
    );
  }

  SendMessagesEntities? sendMessagesEntities;
  SendMessagesUsecase sendMessagesUsecase;
  // List<GetMessagesDatumModel>? messages = [];

  sendMessages() async {
    emit(SendMesssagesLoadingState());
    final result = await sendMessagesUsecase.call(
      parameter: SendMessagesParameters(
        data: SendMessagesTojson(
          message: "message",
          receiverId: "1",
          receiverType: "User",
          senderType: "Instructor",
          senderId: "1",
        ),
      ),
    );
    result.fold(
      (l) {
        emit(SendMessagesErrorState(
          errorMessage: l.message,
        ));
      },
      (r) {
        sendMessagesEntities = r;
        emit(SendMesssagesSuccesState());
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

  @override
  Future<void> close() {
    audioPlayer.dispose();
    audioRecord.dispose();
    controller.dispose();
    return super.close();
  }
}
