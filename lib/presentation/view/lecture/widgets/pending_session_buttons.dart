import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/cancel_session_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/details/get_session_details_model.dart';
import '../../../controller/cancelation_requests/cancelation_requests_state.dart';

class PendingSessionButtons extends StatelessWidget {
  final int sessionId;
  final GetSessionDetailsDataModel? model;
  final LectureCubit cubit;
  final bool isThereRequestToCancelThisSession;

  const PendingSessionButtons({
    super.key,
    required this.sessionId,
    this.model,
    required this.cubit,
    required this.isThereRequestToCancelThisSession,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return BlocSelector<
      CancelationRequestsCubit,
      CancelationRequestsState,
      bool
    >(
      selector: (state) =>
          context.read<CancelationRequestsCubit>().getCancelationRequestsLoader,
      builder: (context, isLoading) {
        return Row(
          children: [
            if (isLoading) ...{
              SizedBox(height: 42.h, width: 123.w, child: ShimmerWidget()),
            } else ...{
              if (!isThereRequestToCancelThisSession) ...{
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
              } else ...{
                CustomElevatedButton(
                  text: "مراجعة الطلب",
                  borderColor: MainColors.primary,
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      RoutePaths.cancelationRequests,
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
              },
            },

            12.pw,
            BlocBuilder<HomePageCubit, HomePageState>(
              builder: (context, state) {
                final homeCubit = context.read<HomePageCubit>();
                final bool isLoading =
                    homeCubit.getMeetingUrlLoader ||
                    homeCubit.changeSessionStatusToStartedLoader;
                return CustomElevatedButton(
                  width: 208.w,
                  text: lang.goToLecture,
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
                  child: isLoading
                      ? CircularProgressIndicator.adaptive()
                      : null,
                );
              },
            ),
          ],
        );
      },
    );
  }
}
