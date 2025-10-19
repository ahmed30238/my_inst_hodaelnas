import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:eazifly/presentation/view/lecture/joined_lecture_screen/widgets/leave_lecture_alert_bottom_heet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DownSideIconsRow extends StatelessWidget {
  const DownSideIconsRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconsContainer(
          containerColor: MainColors.onPrimary,
          iconWidget:  Icon(
            Icons.menu,
            color: MainColors.background,
          ),
          height: 38.h,
          width: 38.w,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: IconsContainer(
            containerColor: MainColors.onPrimary,
            iconWidget:  Icon(
              Icons.mic_off_outlined,
              color: MainColors.background,
            ),
            height: 38.h,
            width: 38.w,
          ),
        ),
        InkWell(
          onTap: () => showModalSheet(
            context,
            isFixedSize: true,
            minHeight: 175.h,
            maxHeight: 175.h,
            widget:  const LeaveLectureAlertBottomSheetDesign(),
          ),
          child: IconsContainer(
            containerColor: MainColors.onError,
            iconWidget:  Icon(
              Icons.logout,
              color: MainColors.background,
            ),
            height: 38.h,
            width: 38.w,
          ),
        ),
      ],
    );
  }
}


