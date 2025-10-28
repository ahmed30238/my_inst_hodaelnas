// ignore_for_file: unnecessary_string_interpolations

import 'package:eazifly/core/enums/chat_types.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/chat_model/get_old_chats_model.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OurCommunity extends StatefulWidget {
  const OurCommunity({super.key});

  @override
  State<OurCommunity> createState() => _OurCommunityState();
}

class _OurCommunityState extends State<OurCommunity> {
  late ChatsCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = ChatsCubit.get(context);
    cubit.getOldChats(
      specificChatType: ChatTypes.private
    );
    cubit.initializeRecordVars();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      body: Column(
        children: [
          40.ph,
          Expanded(
            child: BlocBuilder<ChatsCubit, ChatsState>(
              bloc: cubit,
              builder: (context, state) {
                // Loading state
                if (cubit.getOldChatsLoader) {
                  return const ChatItemShimmerList();
                }

                // Error state
                if (state is GetOldChatsErrorState) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          state.errorMessage,
                          style: TextStyle(color: Colors.red, fontSize: 16.sp),
                        ),
                        10.ph,
                        ElevatedButton(
                          onPressed: () => cubit.getOldChats(
                            specificChatType: ChatTypes.private
                          ),
                          child: Text(lang.tryAgain),
                        ),
                      ],
                    ),
                  );
                }

                // Success state
                final chats = cubit.userList;

                if (chats.isEmpty) {
                  return Center(child: Text(lang.noChatsAvailable));
                }

                return ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: chats.length,
                  separatorBuilder: (context, index) => SeparatedWidget(
                    dividerColor: MainColors.surfaceVariant,
                    verticalPadding: 8.h,
                  ),
                  itemBuilder: (context, index) {
                    GetOldChatsParticipantModel user;
                    if (chats[index].participant1?.type == "User") {
                      user = chats[index].participant1!;
                    } else {
                      user = chats[index].participant2!;
                    }
                    var oldChat = chats[index];
                    return ChatItem(
                      lastMessageContent: oldChat.latestMessage?.message ?? "",
                      profileAvatar: user.image ?? "",
                      name: "${user.name ?? ''}",
                      time:
                          oldChat.createdAt?.toIso8601String().substring(
                            0,
                            10,
                          ) ??
                          "",
                      onTap: () {
                        int chatId = chats[index].id ?? -1;
                        cubit.fillCurrentStudent(chatId);
                        Navigator.pushNamed(
                          context,
                          RoutePaths.dmViewPath,
                          arguments: {
                            "chatId": chatId.toString(),
                            "name": user.name,
                            "image": user.image,
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
