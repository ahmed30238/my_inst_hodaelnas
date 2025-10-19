import 'package:eazifly/core/component/custom_container_button.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpperLectureTimeTablePartItem extends StatelessWidget {
  final String state;
  final String statusLabel;
  final String title;
  final VoidCallback onButtonTap;

  const UpperLectureTimeTablePartItem({
    required this.state,
    required this.title,
    required this.onButtonTap,
    super.key,
    required this.statusLabel,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: state == LectureStatesEnum.started.requestValue ? 8.h : 12.h,
            right: 4.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                child: Text(
                  title,
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
              ),
              4.ph,
              state == LectureStatesEnum.started.requestValue
                  ? Text(
                      lang.program,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 12,
                        color: MainColors.onSurfaceSecondary,
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
        CustomContainerButton(
          onTap: onButtonTap,
          state: state,
          statusLabel: statusLabel,
        ),
      ],
    );
  }
}
