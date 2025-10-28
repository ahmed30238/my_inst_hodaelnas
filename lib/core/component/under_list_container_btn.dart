import 'dart:developer';

import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../presentation/controller/home_page/home_page_state.dart';

class UnderListContainer extends StatelessWidget {
  final int userId;
  final String? studentName;
  final String? studentImage;
  final String? studentId;

  const UnderListContainer({
    super.key,
    required this.userId,
    this.studentName,
    this.studentImage,
    this.studentId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatsCubit, ChatsState>(
      builder: (context, state) {
        var cubit = context.read<ChatsCubit>();
        final StudentsCubit studentsCubit = context.read<StudentsCubit>();
        var homeCubit = context.read<HomePageCubit>();

        return Container(
          color: MainColors.background,
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.only(
              top: 8.w,
              bottom: 32.h,
              right: 16.w,
              left: 16.w,
            ),
            child: BlocSelector<HomePageCubit, HomePageState, bool>(
              selector: (state) => homeCubit.checkChatLoader,
              builder: (context, isLoading) {
                bool totalLoader = isLoading || cubit.getOldChatsLoader;
                return CustomElevatedButton(
                  text: "إرسال رسالة",
                  onPressed: totalLoader
                      ? () {}
                      : () async {
                          var student = studentsCubit.studentsEntities?.data
                              ?.firstWhere(
                                (element) => element.student?.id == userId,
                              )
                              .student;
                          int? chatId = student?.chatId;
                          log("chat id is $chatId");
                          if (chatId != null) {
                            cubit.fillCurrentStudent(chatId);
                            log("${cubit.currentStudent?.name}");
                            if (context.mounted) {
                              Navigator.pushNamed(
                                context,
                                RoutePaths.dmViewPath,
                                arguments: {
                                  "chatId": chatId.toString(),
                                  "name":
                                      "${student?.firstName} ${student?.lastName}",
                                  "image": student?.image,
                                },
                              );
                            }
                            log("returned");
                            return;
                          } else {
                            log(
                              "should not run if student already has a chat id",
                            );
                            await homeCubit
                                .checkChat(receiverId: userId.toString())
                                .then((_) {
                                  String chatId =
                                      homeCubit.checkChatEntity?.data?.id
                                          .toString() ??
                                      "-1";
                                  log("created chat id is $chatId");
                                  if (chatId != "-1") {
                                    cubit.fillCurrentStudent(
                                      int.tryParse(chatId) ?? -1,
                                      name: studentName,
                                      image: studentImage,
                                      id: studentId,
                                      type: "User",
                                    );
                                  }
                                  log(
                                    "name is: ${cubit.currentStudent?.name} type is: ${cubit.currentStudent?.type}",
                                  );
                                  if (context.mounted) {
                                    Navigator.pushNamed(
                                      context,
                                      RoutePaths.dmViewPath,
                                      arguments: {
                                        "chatId": chatId.toString(),
                                        "name":
                                            "${student?.firstName} ${student?.lastName}",
                                        "image": student?.image,
                                      },
                                    );
                                  }
                                });
                          }
                        },

                  color: MainColors.primary,
                  radius: 16.r,
                  child: totalLoader
                      ? CircularProgressIndicator.adaptive()
                      : null,
                );
              },
            ),
          ),
        );
      },
    );
  }
}
