import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/view/chat/widgets/tab_widget.dart';
import 'package:flutter/material.dart';
List<Widget> buildTabsList(ChatsCubit cubit) {
  return List.generate(
    cubit.tabs.length,
        (index) => TabWidget(
      text: cubit.tabs[index],
      isSelected: index == cubit.controller?.index,
    ),
  );
}