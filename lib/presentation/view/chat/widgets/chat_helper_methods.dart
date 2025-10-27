import 'dart:developer';

import 'package:eazifly/data/models/general_models/student_model.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routes/paths.dart';
import '../../../../core/theme/colors/main_colors.dart';
import '../../../controller/home_page/home_page_cubit.dart';

Future<void> handleChatTap(
  GeneralStudentModel? user,
  BuildContext context,
  ChatsCubit cubit,
) async {
  if (user?.id == null) return;

  final homeCubit = context.read<HomePageCubit>();
  homeCubit.startLoadingChat(user?.id);
  try {
    await homeCubit.checkChat(receiverId: user?.id.toString() ?? "");
    if (homeCubit.checkChatEntity?.data?.id != null) {
      final chatId = homeCubit.checkChatEntity?.data?.id ?? 0;
      cubit.fillCurrentStudent(chatId);
      log("current user is ${cubit.currentStudent?.name}");
      if (context.mounted) {
        Navigator.pushNamed(
          context,
          RoutePaths.dmViewPath,
          arguments: {
            "chatId": chatId.toString(),
            "name": "${user?.firstName} ${user?.lastName}",
            "image": user?.image,
          },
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
  } finally {
    homeCubit.stopLoadingChat();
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
