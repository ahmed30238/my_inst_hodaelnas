import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/view/chat/widgets/clients_tap.dart';
import 'package:eazifly/presentation/view/chat/widgets/students_tap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'group_tap.dart';

Widget buildTabBarView(ChatsCubit cubit) {
  return SliverToBoxAdapter(
    child: BlocBuilder<ChatsCubit, ChatsState>(
      bloc: cubit,
      buildWhen: (previous, current) {
        // إعادة البناء فقط عند تغيير البيانات المهمة
        return current is GetMyStudentsLoadingState ||
            current is GetMyStudentsSuccessState ||
            current is GetMyStudentsErrorState ||
            current is ChangeTapbarState;
      },
      builder: (context, state) => SizedBox(
        height: 600.h,
        child: TabBarView(
          controller: cubit.controller,
          children: [
            buildStudentsTab(cubit),
            const ComingSoonTab(),
            buildClientsTab(cubit, context),
          ],
        ),
      ),
    ),
  );
}
