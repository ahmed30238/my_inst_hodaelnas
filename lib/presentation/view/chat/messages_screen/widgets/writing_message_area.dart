import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WritingMessageArea extends StatefulWidget {
  const WritingMessageArea({
    super.key,
  });

  @override
  State<WritingMessageArea> createState() => _WritingMessageAreaState();
}

class _WritingMessageAreaState extends State<WritingMessageArea> {
  @override
  void initState() {
    ChatsCubit.get(context).initMessageListener();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = ChatsCubit.get(context);
    return BlocBuilder<ChatsCubit, ChatsState>(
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
                  onTap: cubit.isMessageNotEmpty
                      ? () {
                          // if (cubit.messageController.text.isNotEmpty) {
                          cubit.sendMessages(
                            context: context,
                          );
                          // }
                        }
                      : () {
                          // cubit.isRecording
                          //     ? cubit.stopRecording()
                          //     : cubit.startRecording();
                        },
                  child: SizedBox(
                    height: 40.h,
                    width: 40.w,
                    child: SvgPicture.asset(
                      cubit.isMessageNotEmpty
                          ? MyImages.sendTo
                          : MyImages.microphone,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
                Expanded(
                  child: CustomTextFormField(
                    filledColor: MainColors.white,
                    controller: cubit.messageController,
                    hintText: "أكتب رسالتك",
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
    );
  }
}
