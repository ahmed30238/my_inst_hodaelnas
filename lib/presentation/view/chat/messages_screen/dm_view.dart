import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/enums/message_type_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/controller/language/applanuage_cubit.dart';
import 'package:eazifly/presentation/view/chat/messages_screen/widgets/message_item.dart';
import 'package:eazifly/presentation/view/chat/messages_screen/widgets/writing_message_area.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../../../core/enums/message_status.dart';

class DmView extends StatefulWidget {
  final String chatId;

  const DmView({super.key, required this.chatId});

  @override
  State<DmView> createState() => _DmViewState();
}

class _DmViewState extends State<DmView> {
  // StreamSubscription? _messageSubscription;
  late ChatsCubit cubit;

  @override
  void initState() {
    cubit = ChatsCubit.get(context);
    cubit.hasMore = true;
    cubit.getMessages(isInitial: true, chatId: widget.chatId);
    cubit.initScrollController(widget.chatId);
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
              dmTitle: cubit.currentStudent != null
                  ? "${cubit.currentStudent?.name}"
                  : "ادارة التطبيق",
              dmImageUrl: cubit.currentStudent?.image,
              leadingIcon: Icons.arrow_back_ios,
              onLeadinTap: () => Navigator.pop(context),
              customAction: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: IconsContainer(
                    width: 48.w,
                    containerColor: MainColors.background,
                    iconWidget: SvgPicture.asset(
                      MyImages.verticalDots,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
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
                Divider(thickness: 1, color: MainColors.surfaceVariant),
                40.ph,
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
                                  isInitial: true,
                                  chatId: widget.chatId,
                                ),
                                child: const Text("Retry"),
                              ),
                            ],
                          ),
                        );
                      }
                      if ((cubit.uiMessages.isEmpty)) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "لا يوجد رسائل",
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 16,
                                  color: MainColors.onSurfaceSecondary,
                                ),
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
                            return Padding(
                              padding: EdgeInsets.all(8.0.r),
                              child: const Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          bool isLastElement = index == messages.length - 1;
                          final message = messages[index];
                          log("building message: ${message.message.message}");

                          String type = "text"; // default
                          // لو في messageType محفوظ، استخدمه
                          if (message.messageType != null) {
                            type = message.messageType!;
                          } else {
                            // لو مفيش، استخدم المنطق القديم
                            switch (message.message.fileType) {
                              case "jpg" || "png":
                                type = "image";
                                break;
                              case "wav" || "mp3" || "m4a":
                                type = "voice_message";
                                break;
                              default:
                                // شوف لو في file path
                                if (message.message.file != null &&
                                    message.message.file!.isNotEmpty) {
                                  String filePath = message.message.file!
                                      .toLowerCase();
                                  if (filePath.endsWith('.jpg') ||
                                      filePath.endsWith('.png') ||
                                      filePath.endsWith('.jpeg')) {
                                    type = "image";
                                  } else if (filePath.endsWith('.wav') ||
                                      filePath.endsWith('.mp3') ||
                                      filePath.endsWith('.m4a')) {
                                    type = "voice_message";
                                  }
                                }
                            }
                          }

                          return TextMessageItem(
                            messageStatus: message.isSending
                                ? MessageStatus.sending
                                : message.isFailed
                                ? MessageStatus.failed
                                : MessageStatus.sent,
                            isLastMessage: isLastElement,
                            file: message.message.file ?? "",
                            messageModel: Message(
                              createdAt: message.message.createdAt == null
                                  ? formatMessageTime(
                                      context,
                                      DateTime.now().toString(),
                                    )
                                  : formatMessageTime(
                                      context,
                                      message.message.createdAt.toString(),
                                    ),
                              type: getMessageType(message.messageType ?? type),
                              content: message.message.message ?? "",
                              isSender:
                                  message.message.senderType == "Instructor",
                            ),
                            messageSenderAvatar:
                                message.message.senderType == "Instructor"
                                ? loginData?.image ?? ""
                                : cubit.currentStudent?.image ?? "",
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const WritingMessageArea(),
        ],
      ),
    );
  }
}

String formatMessageTime(BuildContext context, String createdAt) {
  try {
    // تحويل النص إلى DateTime
    DateTime dateTime = DateTime.parse(createdAt);

    // تحويل إلى التوقيت المحلي
    DateTime localDateTime = dateTime.toLocal();

    DateTime now = DateTime.now();
    Duration difference = now.difference(localDateTime);

    // إذا كان نفس اليوم، اعرض الوقت فقط
    if (difference.inDays == 0) {
      return DateFormat(
        'hh:mm a',
        AppLanguageCubit.isArabic(context) ? "ar" : "en",
      ).format(localDateTime);
    }
    // إذا كان أمس
    else if (difference.inDays == 1) {
      return 'أمس ${DateFormat('hh:mm a', AppLanguageCubit.isArabic(context) ? "ar" : "en").format(localDateTime)}';
    }
    // إذا كان خلال الأسبوع الماضي
    else if (difference.inDays < 7) {
      return DateFormat(
        'EEEE hh:mm a',
        AppLanguageCubit.isArabic(context) ? "ar" : "en",
      ).format(localDateTime);
    }
    // إذا كان أقدم من أسبوع
    else {
      return DateFormat(
        'dd/MM/yyyy hh:mm a',
        AppLanguageCubit.isArabic(context) ? "ar" : "en",
      ).format(localDateTime);
    }
  } catch (e) {
    // في حالة حدوث خطأ، أرجع النص الأصلي
    return createdAt;
  }
}

MessageTypeEnum getMessageType(String type) {
  switch (type) {
    case "text":
      return MessageTypeEnum.text;
    case "image":
      return MessageTypeEnum.image;

    case "voice_message":
      return MessageTypeEnum.voiceMessage;

    default:
      return MessageTypeEnum.text;
  }
}
