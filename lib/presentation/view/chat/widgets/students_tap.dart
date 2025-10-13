import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item_shimmer.dart';
import 'package:eazifly/presentation/view/chat/widgets/separator_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../controller/students/students_state.dart';
import 'chat_helper_methods.dart';
import 'empty_state_widget.dart';
import 'error_widget.dart';
import 'optimized_chat_item.dart';

Widget buildStudentsTab(ChatsCubit cubit, StudentsCubit studentCubit) {
  return BlocBuilder<StudentsCubit, StudentsState>(
    bloc: studentCubit,
    buildWhen: (previous, current) {
      return current is GetMyStudentsLoadingState ||
          current is GetMyStudentsSuccessState ||
          current is GetMyStudentsErrorState ||
          current is GetMyStudentsLoadingMoreState;
    },
    builder: (context, studentsState) {
      if (studentsState is GetMyStudentsLoadingState ||
          studentCubit.studentsEntities == null) {
        return const ChatItemShimmerList();
      }

      if (studentsState is GetMyStudentsErrorState) {
        return buildErrorWidget(
          studentsState.errorMessage,
          () => studentCubit.getMyStudents(context: context),
        );
      }

      final students = studentCubit.studentsEntities?.data ?? [];

      if (students.isEmpty) {
        return const EmptyStateWidget();
      }

      return RefreshIndicator(
        onRefresh: () async {
          await studentCubit.getMyStudents(context: context);
        },
        child: ListView.separated(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          controller: cubit.studentScrollController,
          physics: const BouncingScrollPhysics(),
          cacheExtent: 500.0,
          itemCount:
              students.length + (studentCubit.isLoadingMoreStudents ? 1 : 0),
          separatorBuilder: (context, index) {
            if (studentCubit.isLoadingMoreStudents &&
                index == students.length - 1) {
              return const SizedBox.shrink();
            }
            return const SeparatorWidget();
          },
          itemBuilder: (context, index) {
            if (index == students.length) {
              return ChatItemShimmer();
            }
            final user = students[index].student;
            return OptimizedChatItem(
              // loader: cubit.checkChatLoader,
              user: user!,
              index: index,
              cubit: cubit,
              onTap: () => handleChatTap(user, context, cubit),
            );
          },
        ),
      );
    },
  );
}
