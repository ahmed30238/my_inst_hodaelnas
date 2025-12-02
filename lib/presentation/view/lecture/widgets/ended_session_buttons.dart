import 'dart:developer';

import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/end_session_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/details/get_session_details_model.dart';

class EndedSessionButtons extends StatelessWidget {
  final int sessionId;
  final GetSessionDetailsDataModel? model;
  final LectureCubit cubit;

  const EndedSessionButtons({
    super.key,
    required this.sessionId,
    this.model,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Row(
      children: [
        Expanded(
          child: CustomElevatedButton(
            text: "تسجيل غياب",
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => EndSessionDialog(
                  sessionId: sessionId,
                  onConfirmTap: () async {
                    var homeCubit = context.read<HomePageCubit>();
                    final lectureCubit = context.read<LectureCubit>();
                    homeCubit
                        .changeSessionStatusToMissed(sessionId: sessionId)
                        .then((value) {
                          lectureCubit.getSessionDetails(sessionId: sessionId);
                          homeCubit.getSessions();
                        });
                    back(context);
                  },
                  confirmationMessage:
                      'هل أنت متأكد؟\nلن تتمكن من التراجع عن هذا الإجراء',
                ),
              );
            },
            height: 42.h,
            color: MainColors.error,
            radius: 16.r,
          ),
        ),
        8.pw,
        Expanded(
          child: CustomElevatedButton(
            text: lang.writeReport,
            onPressed: () {
              final userIdsList = List<int>.from(
                  cubit.usersList.map((e) => e.id)
              );

              log("User IDs: $userIdsList");

              Navigator.pushNamed(
                context,
                RoutePaths.lectureReportView,
                arguments: {
                  "programId": model?.programId ?? 0,
                  "sessionId": model?.id ?? 0,
                  "userId": userIdsList,
                },
              );
            },
            height: 42.h,
            color: MainColors.primary,
            radius: 16.r,
          ),
        ),
      ],
    );
  }
}
