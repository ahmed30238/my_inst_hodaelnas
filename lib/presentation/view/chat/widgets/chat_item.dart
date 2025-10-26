import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatItem extends StatelessWidget {
  final String profileAvatar;
  final String name;
  final String lastMessageContent;
  final String time;
  final VoidCallback onTap;
  final bool isFirstChat;
  const ChatItem({
    super.key,
    required this.onTap,
    required this.profileAvatar,
    required this.name,
    required this.lastMessageContent,
    required this.time,
    this.isFirstChat = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SizedBox(
              height: 72.h,
              width: double.infinity,
              child: Row(
                crossAxisAlignment: !isFirstChat
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                mainAxisAlignment: !isFirstChat
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  AvatarImage(
                    height: 48.h,
                    width: 48.w,
                    borderWidth: 1.w,
                    shape: BoxShape.circle,
                    name: name,
                    imageUrl: profileAvatar,
                  ),
                  12.pw,
                  !isFirstChat
                      ? Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    style: MainTextStyle.boldTextStyle(
                                      color: MainColors.onSecondary,
                                      fontSize: 15,
                                    ),
                                  ),
                                  Text(
                                    time,
                                    textAlign: TextAlign.right,
                                    style: MainTextStyle.regularTextStyle(
                                      color: MainColors.onSurfaceSecondary,
                                      fontSize: 12,
                                    ),
                                  )
                                ],
                              ),
                              4.ph,
                              Expanded(
                                child: Text(
                                  lastMessageContent,
                                  style: MainTextStyle.regularTextStyle(
                                    color: MainColors.onSurfaceSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      : Text(
                          name,
                          style: MainTextStyle.boldTextStyle(
                            color: MainColors.onSecondary,
                            fontSize: 15,
                          ),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
