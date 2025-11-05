import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/view/chat/widgets/tabs_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Widget buildOptimizedTabBar(ChatsCubit cubit) {
  return BlocBuilder<ChatsCubit, ChatsState>(
    buildWhen: (previous, current) {
      // إعادة البناء فقط عند تغيير التبويب
      return current is ChangeTapbarState ||
          (previous is! ChatsInitial && current is ChatsInitial);
    },
    builder: (BuildContext context, ChatsState state) {
      return CustomTabBar(
        controller: cubit.controller!,
        tabs: buildTabsList(cubit),
      );
    },
  );
}
