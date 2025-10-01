import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item_shimmer.dart';
import 'package:eazifly/presentation/view/chat/widgets/separator_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_helper_methods.dart';
import 'empty_state_widget.dart';
import 'error_widget.dart';
import 'optimized_chat_item.dart';

Widget buildStudentsTab(ChatsCubit cubit) {
  return BlocBuilder<ChatsCubit, ChatsState>(
    bloc: cubit,
    buildWhen: (previous, current) {
      // إعادة البناء فقط عند تغيير حالة الطلاب
      return current is GetMyStudentsLoadingState ||
          current is GetMyStudentsSuccessState ||
          current is GetMyStudentsErrorState;
    },
    builder: (context, chatsState) {
      if (chatsState is GetMyStudentsLoadingState ||
          cubit.studentsEntities == null) {
        return const ChatItemShimmerList();
      }

      if (chatsState is GetMyStudentsErrorState) {
        return buildErrorWidget(
          chatsState.errorMessage,
              () => cubit.getMyStudents(),
        );
      }

      final students = cubit.studentsEntities?.data ?? [];

      if (students.isEmpty) {
        return const EmptyStateWidget();
      }

      return RefreshIndicator(
        onRefresh: () async {
          await cubit.getMyStudents();
        },
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          // تحسين الأداء للقوائم الطويلة
          cacheExtent: 500.0,
          itemCount: students.length,
          separatorBuilder: (context, index) => const SeparatorWidget(),
          itemBuilder: (context, index) {
            final user = students[index].student;
            return OptimizedChatItem(
              key: ValueKey('chat_item_${user?.id ?? index}'),
              user: user!,
              index: index,
              cubit: cubit,
              onTap: (user, chatId) => handleChatTap(user, chatId, context, cubit),
              // isCurrentStudentAtIndex: _isCurrentStudentAtIndex,
            );
          },
        ),
      );
    },
  );
}