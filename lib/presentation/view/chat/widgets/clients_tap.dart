import 'package:eazifly/core/enums/chat_types.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item_shimmer.dart';
import 'package:eazifly/presentation/view/chat/widgets/separator_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routes/paths.dart';
import '../../../../core/theme/colors/main_colors.dart';
import '../../../../core/theme/text_styles.dart/styles.dart';
import 'chat_item.dart';
import 'error_widget.dart';

Widget buildClientsTab(
  ChatsCubit cubit,
  BuildContext context,
  StudentsCubit studentCubit,
) {
  var lang = context.loc!;
  return BlocBuilder<ChatsCubit, ChatsState>(
    bloc: cubit,
    buildWhen: (previous, current) {
      return current is GetOldChatsLoadingState ||
          current is GetOldChatsSuccessState ||
          current is GetOldChatsErrorState;
    },
    builder: (context, chatsState) {
      if (cubit.getOldChatsLoader) {
        return const ChatItemShimmerList();
      }

      if (chatsState is GetOldChatsErrorState) {
        return buildErrorWidget(
          chatsState.errorMessage,
          () => studentCubit.getMyStudents(context: context),
        );
      }

      final clients = cubit.clientsList;

      if (clients.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.people_outline, size: 64, color: MainColors.primary),
              SizedBox(height: 16.h),
              Text(
                lang.noMessagesWithClients,
                style: MainTextStyle.boldTextStyle(
                  color: MainColors.primary,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 8.h),
              GestureDetector(
                onTap: () {
                  cubit.messageController.text = "اود التواصل مع الادارة";
                  cubit.sendMessages(context: context).then((value) {
                    cubit.getOldChats(specificChatType: ChatTypes.group);
                  });
                },
                child: Text(
                  lang.startConversationWithClients,
                  style: TextStyle(
                    color: MainColors.primary.withValues(alpha: 0.7),
                    fontSize: 14.sp,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: () async {
          await studentCubit.getMyStudents(context: context);
        },
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          cacheExtent: 500.0,
          itemCount: clients.length,
          separatorBuilder: (context, index) => const SeparatorWidget(),
          itemBuilder: (context, index) {
            final client = clients[index];
            return Column(
              children: [
                ChatItem(
                  isFirstChat: true,
                  lastMessageContent: "",
                  profileAvatar: "",
                  name: "ادارة التطبيق",
                  time: "",
                  onTap: () {
                    final int chatId = client.id ?? 0;
                    // cubit.clearCurrentStudent();
                    cubit.fillCurrentGroupChatId(chatId.toString());
                    // cubit.fillCurrentClient(index);
                    cubit.hasMore = true;
                    Navigator.pushNamed(
                      context,
                      RoutePaths.dmViewPath,
                      arguments: {
                        "chatId": chatId.toString(),
                        "name": "إدارة التطبيق",
                        "image": "",
                      },
                    );
                    // return handleChatTap(user, chatId, context, cubit);
                  },
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
