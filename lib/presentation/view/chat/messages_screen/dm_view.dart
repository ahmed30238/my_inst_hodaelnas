import 'dart:convert';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/enums/message_type_enum.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/view/chat/messages_screen/message_item.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_storage/get_storage.dart';

class DmView extends StatefulWidget {
  final int studentId;
  const DmView({
    super.key,
    required this.studentId,
  });

  @override
  State<DmView> createState() => _DmViewState();
}

class _DmViewState extends State<DmView> {
  late LoginDataModel loginData;
  @override
  void initState() {
    loginData = LoginDataModel.fromJson(
      jsonDecode(GetStorage().read(StorageEnum.loginModel.name)),
    );
    ChatsCubit.get(context).getMessages(isInitial: true);
    ChatsCubit.get(context).initScorllController();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = ChatsCubit.get(context);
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

                Expanded(
                  child: BlocBuilder(
                    bloc: cubit,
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
                                onPressed: () =>
                                    cubit.getMessages(isInitial: true),
                                child: const Text("Retry"),
                              ),
                            ],
                          ),
                        );
                      }
                  
                      final messages = cubit.uiMessages;
                      return SizedBox(
                        // height: 600.h,
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          controller: cubit.scrollController,
                          reverse: true,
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
                  
                            final message = messages[index];
                            return TextMessageItem(
                              messageModel: Message(
                                  type: MessageTypeEnum.text,
                                  content: message.message.message ?? "",
                                  isSender: message.message.senderType == "Instructor"),
                              messageSenderAvatar: loginData.image ?? "",
                            );
                          },
                        ),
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
          BlocBuilder<ChatsCubit, ChatsState>(
            bloc: cubit,
            builder: (context, state) {
              return Container(
                color: MainColors.veryLightGrayFormField,
                padding: EdgeInsets.only(bottom: 20.h, top: 8.h),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          if (cubit.messageController.text.isNotEmpty) {
                            cubit.sendMessages();
                          }
                          // cubit.isRecording
                          //     ? cubit.stopRecording()
                          //     : cubit.startRecording();
                        },
                        child: SizedBox(
                          height: 40.h,
                          width: 40.w,
                          child: SvgPicture.asset(
                            MyImages.microphone,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      ),
                      Expanded(
                        child: CustomTextFormField(
                          filledColor: MainColors.white,
                          controller: cubit.messageController,
                          hintText: "أكتب رسالتك",
                          // onFieldSubmitted: (value) {
                          //   if (value.isNotEmpty) {
                          //     cubit.sendMessages();
                          //   }
                          // },
                        ),
                      ),
                      InkWell(
                        onTap: () => cubit.pickImages(),
                        child: SizedBox(
                          height: 40.h,
                          width: 40.w,
                          child: SvgPicture.asset(
                            MyImages.gallery,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
