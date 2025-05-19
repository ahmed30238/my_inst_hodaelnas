import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/voice_message_widget.dart';
import 'package:eazifly/core/enums/message_type_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextMessageItem extends StatelessWidget {
  final bool? isLastMesage;
  final bool? isThereImages;
  // final String? message;
  final String messageSenderAvatar;
  final Message messageModel;

  const TextMessageItem({
    super.key,
    this.isLastMesage = true,
    this.isThereImages = false,
    // this.message,
    required this.messageModel,
    required this.messageSenderAvatar,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = ChatsCubit.get(context);
    return Directionality(
      textDirection: messageModel.isSender ? TextDirection.rtl : TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AvatarImage(
            height: 28.h,
            width: 28.w,
            shape: BoxShape.circle,
            imageUrl: messageSenderAvatar,
          ),
          8.pw,
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                constraints: BoxConstraints(
                  minHeight: 40.h,
                  minWidth: 100.w,
                ),
                decoration: BoxDecoration(
                  color: messageModel.isSender
                      ? messageModel.type == MessageTypeEnum.voiceMessage
                          ? MainColors.grayBorderColor
                          : MainColors.greenTeal
                      : MainColors.grayBorderColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(messageModel.isSender ? 16.r : 0),
                    topRight:
                        Radius.circular(messageModel.isSender ? 0.r : 16.r),
                    bottomLeft: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: _buildMessageContent(messageModel),
                  ),
                ),
              ),
              8.ph,
              isThereImages!
                  ? SizedBox(
                      height: 104.h,
                      width: 261.w,
                      child: ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          var pickedFile = (cubit.images)[index];
                          return Container(
                            height: 84.h,
                            width: 104.w,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Image.file(
                              pickedFile,
                              height: 84.h,
                              width: 104.w,
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => 8.pw,
                        itemCount: cubit.images.length,
                      ),
                    )
                  : 0.ph,
              8.ph,
              isLastMesage!
                  ? Text(
                      '12/2/2024',
                      textAlign: TextAlign.center,
                      style: MainTextStyle.regularTextStyle(
                        color: MainColors.grayTextColors,
                        fontSize: 11,
                      ),
                    )
                  : 0.ph,
            ],
          )
        ],
      ),
    );
  }
}

Widget _buildMessageContent(Message message) {
  switch (message.type) {
    case MessageTypeEnum.text:
      return Text(
        message.content,
        style: MainTextStyle.boldTextStyle(
          color: message.isSender ? MainColors.white : MainColors.blackText,
          fontSize: 12,
        ),
      );
    case MessageTypeEnum.image:
      return Image.network(
        message.content,
        width: 200,
        height: 200,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.broken_image),
      );
    case MessageTypeEnum.voiceMessage:
      return const VoiceMessageWidget(
        backgroundColor: MainColors.transparentColor,
      );
    default:
      return const SizedBox.shrink();
  }
}
