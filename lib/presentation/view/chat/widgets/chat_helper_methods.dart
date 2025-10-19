import 'dart:developer';

import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routes/paths.dart';
import '../../../../core/theme/colors/main_colors.dart';
import '../../../../data/models/home/get_my_students_model/get_my_students_model.dart';
import '../../../controller/home_page/home_page_cubit.dart';

Future<void> handleChatTap(
  StudentModel? user,
  BuildContext context,
  ChatsCubit cubit,
) async {
  if (user?.id == null) return;

  try {
    final homeCubit = context.read<HomePageCubit>();
    await homeCubit.checkChat(receiverId: user?.id.toString() ?? "");
    if (homeCubit.checkChatEntity?.data?.id != null) {
      final chatId = homeCubit.checkChatEntity?.data?.id ?? 0;
      await cubit.getOldChats();
      // عشان انا معتمد علي ال
      // old chats
      // في اني بملا بيانات الطالب والطالب اساسا بيتضاف لل
      // old chats
      // بعد ما بعمل
      // check chats
      // بالتالي لازم ارجع استدعي
      // old chats
      // عشان البيانات تتحدث
      cubit.fillCurrentStudent(chatId);
      log("current user is ${cubit.currentStudent?.name}");

      // await Future.delayed(const Duration(milliseconds: 50));

      if (context.mounted) {
        Navigator.pushNamed(
          context,
          RoutePaths.dmViewPath,
          arguments: {"chatId": chatId.toString()},
        );
      }
    } else {
      if (!context.mounted) {
        return;
      }
      showErrorSnackBar("فشل في إنشاء المحادثة", context);
    }
  } catch (e) {
    if (!context.mounted) {
      return;
    }
    log("Error in chat tap: $e");
    showErrorSnackBar("حدث خطأ أثناء فتح المحادثة", context);
  }
}

void showErrorSnackBar(String message, BuildContext context) {
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: MainColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
