import 'package:eazifly/data/models/general_models/student_model.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptimizedChatItem extends StatelessWidget {
  final GeneralStudentModel user;
  final int index;
  final ChatsCubit cubit;
  final Function() onTap;

  const OptimizedChatItem({
    super.key,
    required this.user,
    required this.index,
    required this.cubit,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomePageCubit, HomePageState, int?>(
      selector: (state) {
        return context.read<HomePageCubit>().loadingChatUserId;
      },
      builder: (context, loadingUserId) {
        final isThisUserLoading = loadingUserId == user.id;

        return Stack(
          children: [
            ChatItem(
              isFirstChat: true,
              lastMessageContent: "",
              profileAvatar: user.image ?? "",
              name: "${user.firstName ?? ''} ${user.lastName ?? ''}",
              time: "",
              onTap: loadingUserId != null ? null : onTap,
            ),
            if (isThisUserLoading)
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
