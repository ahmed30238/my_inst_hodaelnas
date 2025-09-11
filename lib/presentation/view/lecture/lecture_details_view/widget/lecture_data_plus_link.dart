import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/details/get_session_details_model.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_link_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureDataPlusLinkRow extends StatelessWidget {
  const LectureDataPlusLinkRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 100.w,
          height: 72.h,
          decoration: BoxDecoration(
              color: MainColors.inputFill,
              borderRadius: BorderRadius.circular(12.r)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              12.ph,
              Text(
                lang.lectureData,
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                  color: MainColors.onSurfaceSecondary,
                ),
              ),
              8.ph,
              InkWell(
                onTap: () {},
                child: Text(
                  lang.viaZoomApp,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.onSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        16.pw,
        LectureLink(
          linkAlignment: MainAxisAlignment.start,
          width: 227.w,
          model: GetSessionDetailsDataModel(),
        ),
      ],
    );
  }
}