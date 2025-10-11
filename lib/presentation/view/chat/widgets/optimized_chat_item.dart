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
  final Function() onTap;
  final List<bool>? loader;

  const OptimizedChatItem({
    super.key,
    required this.user,
    required this.index,
    required this.cubit,
    required this.onTap,
    this.loader,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomePageCubit, HomePageState, bool>(
      selector: (state) {
        return context.read<HomePageCubit>().checkChatLoader;
      },
      builder: (context, isCheckingChat) {
        return Stack(
          children: [
            ChatItem(
              isFirstChat: true,
              lastMessageContent: "",
              profileAvatar: user.image ?? "",
              name: "${user.firstName ?? ''} ${user.lastName ?? ''}",
              time: "",
              onTap: isCheckingChat == true ? () {} : onTap,
            ),
            if (isCheckingChat && loader?[index] == true)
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
