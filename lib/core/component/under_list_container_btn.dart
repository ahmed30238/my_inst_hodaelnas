import 'dart:developer';

import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UnderListContainer extends StatelessWidget {
  final int userId;
  final int? chatId;
  const UnderListContainer({
    super.key,
    required this.userId,
    this.chatId,
  });

  @override
  Widget build(BuildContext context) {
    // var stdCubit = StudentsCubit.get(context);

    return BlocProvider(
      create: (context) => ChatsCubit(
        getMessagesUsecase: sl(),
        getMyStudentsUsecase: sl(),
        getOldChatsUsecase: sl(),
        sendMessagesUsecase: sl(),
      )..getOldChats(),
      child: BlocBuilder<ChatsCubit, ChatsState>(
        builder: (context, state) {
          var cubit = context.read<ChatsCubit>();
          // cubit.initMessageListener();
          return Container(
            color: MainColors.white,
            width: double.infinity,
            child: Padding(
              padding: EdgeInsets.only(
                top: 8.w,
                bottom: 32.h,
                right: 16.w,
                left: 16.w,
              ),
              child: CustomElevatedButton(
                text: "إرسال رسالة",
                onPressed: () async {
                  if (chatId != null) {
                    cubit.fillCurrentStudent(
                      cubit.getOldChatsEntities?.data?.indexWhere(
                            (element) => element.id == chatId,
                          ) ??
                          -1,
                    );
                    Future.delayed(
                      const Duration(milliseconds: 100),
                      () {
                        Navigator.pushNamed(
                          context,
                          RoutePaths.dmViewPath,
                          arguments: {
                            "chatId": chatId.toString(),
                          },
                        );
                      },
                    );
                    log("returned");
                    return;
                  }
                  log("shouldnt run");
                  var homeCubit = context.read<HomePageCubit>();
                  await homeCubit.checkChat(receiverId: userId.toString()).then(
                    (value) {
                      String chatId =
                          homeCubit.checkChatEntity?.data?.id.toString() ??
                              "-1";
                      log("this is chat index ${cubit.getOldChatsEntities?.data?.indexWhere((element) => element.id == int.tryParse(chatId))}");
                      cubit.fillCurrentStudent(
                        cubit.getOldChatsEntities?.data?.indexWhere(
                              (element) => element.id == int.tryParse(chatId),
                            ) ??
                            -1,
                      );
                      log("name is: ${cubit.currentStudent?.name} type is: ${cubit.currentStudent?.type}");
                      Future.delayed(
                        const Duration(milliseconds: 200),
                        () {
                          Navigator.pushNamed(
                            context,
                            RoutePaths.dmViewPath,
                            arguments: {
                              "chatId": chatId,
                            },
                          );
                        },
                      );
                    },
                  );
                },
                color: MainColors.blueTextColor,
                radius: 16.r,
              ),
            ),
          );
        },
      ),
    );
  }
}

// Future<dynamic> showSendMessageBottomSheet(BuildContext context,
//     ChatsCubit cubit, int userId, StudentsCubit stdCubit) {
//   print("$userId from bottom");
//   return showModalSheet(
//     context,
//     isFixedSize: true,
//     maxHeight: 400.h,
//     minHeight: 400.h,
//     widget: BlocProvider.value(
//       value: stdCubit,
//       // create: (context) => (),
//       child: CustomBottomSheetDesign(
//         widget: Column(
//           children: [
//             24.ph,
//             BlocBuilder<ChatsCubit, ChatsState>(
//               bloc: cubit,
//               builder: (context, state) {
//                 return Container(
//                   color: MainColors.veryLightGrayFormField,
//                   padding: EdgeInsets.only(bottom: 20.h, top: 8.h),
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 16.w),
//                     child: Row(
//                       children: [
//                         InkWell(
//                           onTap: cubit.isMessageNotEmpty
//                               ? () async {
//                                   if (cubit.messageController.text.isNotEmpty) {
//                                     await cubit.sendMessages(
//                                         userId: userId, context: context);
//                                     delightfulToast(
//                                       message: "تم ارسال الرسالة بنجاح",
//                                       context: context,
//                                     );
//                                   }
//                                 }
//                               : () {
//                                   cubit.isRecording
//                                       ? cubit.stopRecording()
//                                       : cubit.startRecording();
//                                 },
//                           child: SizedBox(
//                             height: 40.h,
//                             width: 40.w,
//                             child: SvgPicture.asset(
//                               cubit.isMessageNotEmpty
//                                   ? MyImages.search
//                                   : MyImages.microphone,
//                               fit: BoxFit.scaleDown,
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: CustomTextFormField(
//                             filledColor: MainColors.white,
//                             controller: cubit.messageController,
//                             hintText: "أكتب رسالتك",
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () => cubit.pickImages(),
//                           child: SizedBox(
//                             height: 40.h,
//                             width: 40.w,
//                             child: SvgPicture.asset(
//                               MyImages.gallery,
//                               fit: BoxFit.scaleDown,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }
