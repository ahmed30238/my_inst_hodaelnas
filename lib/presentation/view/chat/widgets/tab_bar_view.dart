import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/chat/widgets/clients_tap.dart';
import 'package:eazifly/presentation/view/chat/widgets/students_tap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'group_tap.dart';

Widget buildTabBarView(ChatsCubit cubit, StudentsCubit studentCubit) {
  return SliverToBoxAdapter(
    child: BlocBuilder<ChatsCubit, ChatsState>(
      bloc: cubit,
      builder: (context, state) => SizedBox(
        height: 600.h,
        child: TabBarView(
          controller: cubit.controller,
          children: [
            buildStudentsTab(cubit, studentCubit),
            const ComingSoonTab(),
            buildClientsTab(cubit, context, studentCubit),
          ],
        ),
      ),
    ),
  );
}
