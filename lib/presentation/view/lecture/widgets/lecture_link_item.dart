import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../data/models/details/get_session_details_model.dart';

class LectureLink extends StatelessWidget {
  final MainAxisAlignment? linkAlignment;
  final double? width;
  final GetSessionDetailsDataModel model;

  const LectureLink({
    super.key,
    this.width,
    this.linkAlignment,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Container(
      width: width ?? 127.w,
      height: 80.h,
      decoration: BoxDecoration(
        color: MainColors.inputFill,
        borderRadius: 12.cr,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.r),
            child: Text(
              lang.link,
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
          ),
          8.ph,
          Row(
            mainAxisAlignment: linkAlignment ?? MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                MyImages.zoomIcon,
                height: 20.h,
                width: 20.w,
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  model.status?.key == LectureStatesEnum.finished.requestValue
                      ? MainColors.onSurfaceSecondary
                      : MainColors.primary,
                  BlendMode.srcIn,
                ),
              ),
              4.pw,
              InkWell(
                onTap: () {
                  handleJoinSession(
                    context: context,
                    cubit: context.read<HomePageCubit>(),
                    sessionId: model.id ?? 0,
                    meetingUrl: model.meetingUrl,
                    sessionStartTime: model.sessionDatetime,
                    duration: int.tryParse(model.duration ?? "0") ?? 0,
                    lectureState: model.status?.key ?? "",
                  );
                },
                child: Text(
                  model.host ?? "",
                  style:
                      MainTextStyle.mediumTextStyle(
                        fontSize: 14,
                        color:
                            model.status?.key ==
                                LectureStatesEnum.finished.requestValue
                            ? MainColors.onSurfaceSecondary
                            : MainColors.primary,
                      ).copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor:
                            model.status?.key ==
                                LectureStatesEnum.finished.requestValue
                            ? MainColors.onSurfaceSecondary
                            : MainColors.primary,
                      ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
