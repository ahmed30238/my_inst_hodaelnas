import 'dart:developer';

import 'package:eazifly/core/extensions/context.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/models/details/get_session_details_model.dart';
import '../../../controller/home_page/home_page_cubit.dart';

String gettingSessionTimeMessage ({
  required BuildContext context,
  GetSessionDetailsDataModel? model,
  required int sessionId,
}) {
  var lang = context.loc!;
  int duration =
      int.tryParse(model?.duration ?? "0") ??
          0;
  var timeDifference = model?.sessionDatetime?.difference(
    DateTime.now(),
  );

  String timeMessage = lang.sessionFinished;

  if (timeDifference != null) {
    if (timeDifference.isNegative) {
      final minutesPassed = timeDifference.inMinutes.abs();

      if (minutesPassed > duration) {
        timeMessage = lang.sessionFinished;
        log("$sessionId");
        context.read<HomePageCubit>().changeSessionStatus(
          sessionId: sessionId,
          status: "ended",
        );
      } else {
        context.read<HomePageCubit>().changeSessionStatus(
          sessionId: sessionId,
          status: "started",
        );
        timeMessage = lang.sessionInProgress;
      }
    } else {
      final totalMinutes = timeDifference.inMinutes;
      final totalHours = timeDifference.inHours;
      final days = totalHours ~/ 24;
      final remainingHours = totalHours % 24;
      final minutes = totalMinutes % 60;

      if (days > 0) {
        timeMessage =
        "${lang.after} $days ${lang.day}${days == 2
            ? context.isArabicLanguage
            ? "ين"
            : ""
            : ""}";
        if (remainingHours > 0) {
          timeMessage += " و$remainingHours ${lang.hour}";
        }
      } else if (totalHours > 0) {
        timeMessage =
        "${lang.after} $totalHours ${lang.hour}${minutes > 0 ? " ${lang.and}$minutes ${lang.minute}" : ""}";
      } else if (minutes > 0) {
        timeMessage = "${lang.after} $minutes ${lang.minute}";
      } else {
        timeMessage = lang.now;
      }
    }
  }
  return timeMessage;
}