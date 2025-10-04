import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/cancel_session_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/details/get_session_details_model.dart';

class PendingSessionButtons extends StatelessWidget {
  final int sessionId;
  final GetSessionDetailsDataModel? model;
  final LectureCubit cubit;

  const PendingSessionButtons({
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
        CustomElevatedButton(
          text: lang.cancelLecture,
          borderColor: MainColors.primary,
          onPressed: () async {
            showModalSheet(
              isFixedSize: true,
              minHeight: 405.h,
              context,
              widget: BlocProvider.value(
                value: cubit,
                child: CancelSessionBottomSheetWidget(
                  cubit: cubit,
                  sessionId: sessionId,
                ),
              ),
            );
          },
          textStyle: MainTextStyle.mediumTextStyle(
            fontSize: 14,
            color: MainColors.primary,
          ),
          height: 42.h,
          width: 123.w,
          color: MainColors.background,
          radius: 16.r,
        ),
        12.pw,
        CustomElevatedButton(
          width: 208.w,
          text: lang.goToLecture,
          onPressed: () async {
            // var homeCubit = context
            //     .read<HomePageCubit>();
            // await homeCubit.changeSessionStatus(
            //   sessionId: sessionId,
            //   status: LectureStatesEnum
            //       .started
            //       .requestValue,
            // );
            // openUrl(model?.meetingUrl ?? '');
            handleJoinSession(
              context: context,
              cubit: context.read<HomePageCubit>(),
              sessionId: model?.id ?? 0,
              meetingUrl: model?.meetingUrl ?? '',
              sessionStartTime: model?.sessionDatetime,
              duration: int.tryParse(model?.duration ?? "") ?? 0,
              lectureState: model?.status?.key ?? "",
            );
          },
          height: 42.h,
          color: MainColors.primary,
          radius: 16.r,
        ),
      ],
    );
  }
}
