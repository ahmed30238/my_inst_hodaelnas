import 'dart:convert';
import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/enums/message_type_enum.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/chat/messages_screen/widgets/message_item.dart';
import 'package:eazifly/presentation/view/chat/messages_screen/widgets/writing_message_area.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_storage/get_storage.dart';

class DmView extends StatefulWidget {
  final String chatId;
  const DmView({
    super.key,
    required this.chatId,
  });

  @override
  State<DmView> createState() => _DmViewState();
}

class _DmViewState extends State<DmView> {
  late LoginDataModel loginData;
  // StreamSubscription? _messageSubscription;
  late ChatsCubit cubit;

  @override
  void initState() {
    cubit = ChatsCubit.get(context);
    loginData = LoginDataModel.fromJson(
      jsonDecode(GetStorage().read(StorageEnum.loginModel.name)),
    );
    cubit.getMessages(isInitial: true, chatId: widget.chatId);
    cubit.initScorllController(widget.chatId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kTextTabBarHeight.h),
        child: BlocBuilder<ChatsCubit, ChatsState>(
          builder: (context, state) {
            return CustomAppBar(
              onTitleTapped: () {},
              isDmView: true,
              isCenterTitle: true,
              mainTitle: "",
              leadingText: "الرسائل",
              dmTitle:
                  "${cubit.currentStudent?.firstName} ${cubit.currentStudent?.lastName}",
              dmImageUrl: cubit.currentStudent?.image,
              leadingIcon: Icons.arrow_back_ios,
              onLeadinTap: () => Navigator.pop(context),
              customAction: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: IconsContainer(
                    width: 48.w,
                    containerColor: MainColors.white,
                    iconWidget: SvgPicture.asset(
                      MyImages.verticalDots,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                const Divider(
                  thickness: 1,
                  color: MainColors.lightGray,
                ),
                40.ph,
                // Expanded(
                //   child: StreamBuilder<List<MessageUIModel>>(
                //     stream: cubit.messagesStream,
                //     initialData: cubit.uiMessages,
                //     builder: (context, snapshot) {
                //       // if (state is GetMesssagesLoadingState &&
                //       //     snapshot.data == null) {
                //       //   return const Center(child: CircularProgressIndicator());
                //       // }
                //       // if (state is GetMessagesErrorState &&
                //       //     (snapshot.data == null || snapshot.data!.isEmpty)) {
                //       //   return Center(
                //       //     child: Column(
                //       //       mainAxisAlignment: MainAxisAlignment.center,
                //       //       children: [
                //       //         Text(state.errorMessage),
                //       //         const SizedBox(height: 8),
                //       //         ElevatedButton(
                //       //           onPressed: () => cubit.getMessages(
                //       //               isInitial: true, chatId: widget.chatId),
                //       //           child: const Text("Retry"),
                //       //         ),
                //       //       ],
                //       //     ),
                //       //   );
                //       // }

                //       final messages = snapshot.data ?? [];
                //       log("StreamBuilder rebuilding with ${messages.length} messages");

                //       return ListView.builder(
                //         shrinkWrap: true,
                //         reverse: true,
                //         physics: const BouncingScrollPhysics(),
                //         controller: cubit.scrollController,
                //         padding: const EdgeInsets.symmetric(vertical: 16),
                //         itemCount: messages.length + (cubit.hasMore ? 1 : 0),
                //         itemBuilder: (context, index) {
                //           if (index == messages.length) {
                //             // Show bottom loader when more data is available
                //             return const Padding(
                //               padding: EdgeInsets.all(8.0),
                //               child: Center(child: CircularProgressIndicator()),
                //             );
                //           }
                //           bool isLastElement = index == 0;
                //           final message = messages[index];
                //           log("building message: ${message.message.message}");

                //           return TextMessageItem(
                //             isLastMesage: isLastElement,
                //             messageModel: Message(
                //               type: MessageTypeEnum.text,
                //               content: message.message.message ?? "",
                //               isSender:
                //                   message.message.senderType == "Instructor",
                //             ),
                //             messageSenderAvatar:
                //                 message.message.senderType == "Instructor"
                //                     ? loginData.image ?? ""
                //                     : cubit.studentsEntities?.data?[0].student
                //                             ?.image ??
                //                         "",
                //           );
                //         },
                //       );
                //     },
                //   ),
                // ),

                Expanded(
                  child: BlocBuilder<ChatsCubit, ChatsState>(
                    builder: (context, state) {
                      if (state is GetMesssagesLoadingState &&
                          (cubit.uiMessages.isEmpty)) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state is GetMessagesErrorState &&
                          (cubit.uiMessages.isEmpty)) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(state.errorMessage),
                              const SizedBox(height: 8),
                              ElevatedButton(
                                onPressed: () => cubit.getMessages(
                                    isInitial: true, chatId: widget.chatId),
                                child: const Text("Retry"),
                              ),
                            ],
                          ),
                        );
                      }
                      final messages = cubit.uiMessages;
                      return ListView.builder(
                        shrinkWrap: true,
                        reverse: true,
                        physics: const BouncingScrollPhysics(),
                        controller: cubit.scrollController,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        itemCount: messages.length + (cubit.hasMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == messages.length) {
                            // Show bottom loader when more data is available
                            return const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          bool isLastElement = index == messages.length - 1;
                          final message = messages[index];
                          log("building message: ${message.message.message}");

                          return TextMessageItem(
                            isLastMesage: isLastElement,
                            messageModel: Message(
                              type: MessageTypeEnum.text,
                              content: message.message.message ?? "",
                              isSender:
                                  message.message.senderType == "Instructor",
                            ),
                            messageSenderAvatar:
                                message.message.senderType == "Instructor"
                                    ? loginData.image ?? ""
                                    : cubit.currentStudent?.image ?? "",
                          );
                        },
                      );
                    },
                  ),
                ),

                // 10.ph,
                // BlocBuilder(
                //   bloc: cubit,
                //   builder: (context, state) => cubit.isRecording
                //       ? const Text("recording...")
                //       : const Text("stopped"),
                // ),
                // // if (!cubit.isRecording && cubit.recordPath != null)
                // ElevatedButton(
                //   onPressed: () {
                //     cubit.isPlaying ? cubit.stopAudio() : cubit.playAudio();
                //   },
                //   child: BlocBuilder(
                //     bloc: cubit,
                //     builder: (context, state) => Text(
                //       cubit.isPlaying ? "playing ..." : "Not Playing",
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
          const WritingMessageArea(),
        ],
      ),
    );
  }
}
