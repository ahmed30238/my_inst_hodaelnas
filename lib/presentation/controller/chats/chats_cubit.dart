import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit() : super(ChatsInitial());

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
  String recordPath = "";
  initializeRecordVars() {
    audioPlayer = AudioPlayer();
    audioRecord = AudioRecorder();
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
      print(recordPath);
      emit(StartRecordState());
    }
  }

  Future<void> stopRecording() async {
    String? path = await audioRecord.stop();
    print(path);
    isRecording = false;
    print("saved at $path");
    // recordPath = path!;
    emit(StopRecordState());
  }

  Future<void> playAudio() async {
    // Source urlSource = UrlSource(recordPath);
    await audioPlayer.play(DeviceFileSource(recordPath));
    print("path ${DeviceFileSource(recordPath)}");
    emit(PlayRecordState());

    // emit(StopRecordState());
  }

  // disposing() {

  // }
  @override
  Future<void> close() {
        audioPlayer.dispose();
    audioRecord.dispose();
    // TODO: implement close
    return super.close();
  }
}
