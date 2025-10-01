import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/home/get_my_students_model/get_my_students_model.dart';

class OptimizedChatItem extends StatelessWidget {
  final StudentModel user;
  final int index;
  final ChatsCubit cubit;
  final Function(StudentModel user, int chatId) onTap;

  // final bool Function(int index) isCurrentStudentAtIndex;

  const OptimizedChatItem({
    super.key,
    required this.user,
    required this.index,
    required this.cubit,
    required this.onTap,
    // required this.isCurrentStudentAtIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomePageCubit, HomePageState>(
      buildWhen: (previous, current) {
        // إعادة البناء فقط عند تغيير حالة التحميل
        return current is CheckChatLoadingState ||
            current is CheckChatSuccessState ||
            current is CheckChatErrorState;
      },
      builder: (context, homeState) {
        final homeCubit = context.read<HomePageCubit>();
        final isCheckingChat = homeCubit.checkChatLoader;
        final chatId = homeCubit.checkChatEntity?.data?.id ?? 0;

        return Stack(
          children: [
            ChatItem(
              isFirstChat: true,
              lastMessageContent: "",
              profileAvatar: user.image ?? "",
              name: "${user.firstName ?? ''} ${user.lastName ?? ''}",
              time: "",
              onTap: isCheckingChat
                  ? () {}
                  : () {
                onTap(user, chatId);
              },
            ),
            if (isCheckingChat)
              Positioned.fill(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.1),
                  child: Center(
                    child: SizedBox(
                      width: 20.w,
                      height: 20.h,
                      child: CircularProgressIndicator.adaptive(strokeWidth: 2),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}