import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/component/custom_elevated_btn.dart';
import '../../../../data/models/details/get_session_details_model.dart';
import '../../../controller/home_page/home_page_state.dart';
import 'end_session_dialog.dart';

class StartedSessionButtons extends StatelessWidget {
  final int sessionId;
  final GetSessionDetailsDataModel? model;

  const StartedSessionButtons({super.key, required this.sessionId, this.model});

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Row(
      children: [
        CustomElevatedButton(
          text: "إنهاء المحاضرة",
          borderColor: MainColors.error,
          onPressed: () async {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return EndSessionDialog(
                  sessionId: sessionId,
                  confirmationMessage:
                      'هل أنت متأكد من إنهاء المحاضرة؟\nلن تتمكن من التراجع عن هذا الإجراء',
                  onConfirmTap: () {
                    final homeCubit = context.read<HomePageCubit>();
                    final lectureCubit = context.read<LectureCubit>();
                    homeCubit
                        .changeSessionStatusToEnded(sessionId: sessionId)
                        .then((value) {
                          lectureCubit.getSessionDetails(sessionId: sessionId);
                          homeCubit.getSessions();
                        });
                    back(context);
                  },
                );
              },
            );
          },
          textStyle: MainTextStyle.mediumTextStyle(
            fontSize: 14,
            color: MainColors.error,
          ),
          height: 42.h,
          width: 123.w,
          color: MainColors.onError,
          radius: 16.r,
        ),
        12.pw,
        BlocBuilder<HomePageCubit, HomePageState>(
          builder: (context, state) {
            final homeCubit = context.read<HomePageCubit>();
            final bool isLoading = homeCubit.getMeetingUrlLoader;
            return CustomElevatedButton(
              width: 208.w,
              text: lang.reEnter,
              onPressed: isLoading
                  ? null
                  : () async {
                      handleJoinSession(
                        context: context,
                        sessionId: model?.id ?? 0,
                        sessionStartTime: model?.sessionDatetime,
                        duration: int.tryParse(model?.duration ?? "") ?? 0,
                        lectureState: model?.status?.key ?? "",
                      );
                    },
              height: 42.h,
              color: MainColors.primary,
              radius: 16.r,
              child: isLoading ? CircularProgressIndicator.adaptive() : null,
            );
          },
        ),
      ],
    );
  }
}
