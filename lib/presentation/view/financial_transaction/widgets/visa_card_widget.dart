import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/lower_visa_card_widget.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/upper_side_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VisaCardWidgt extends StatelessWidget {
  const VisaCardWidgt({
    super.key,
    required this.white,
  });

  final Color white;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment.center,
          child: Container(
            width: 327.w,
            height: 174.h,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            decoration: BoxDecoration(
              color: MainColors.onPrimary,
              borderRadius: 12.cr,
            ),
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 19.w),
            width: 327.w,
            height: 174.h,
            decoration: BoxDecoration(
              borderRadius: 12.cr,
              gradient: LinearGradient(
                colors: [
                  MainColors.onPrimary,
                  MainColors.onPrimary,
                  MainColors.background.withValues(alpha: .2),
                ],
                begin: Alignment.center,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Column(
              children: [
                15.ph,
                UpperSideCardWidget(white: white),
                50.ph,
                LowerSideVisaCardWidget(white: white),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
