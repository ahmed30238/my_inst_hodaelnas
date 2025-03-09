import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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


  var tabs = [
    "الطلاب",
    "المجموعات",
    "خدمة العملاء",
  ];
}
