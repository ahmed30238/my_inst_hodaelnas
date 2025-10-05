import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContainerButton extends StatelessWidget {
  final String state;
  final String statusLabel;
  final VoidCallback onTap;
  const CustomContainerButton({
    super.key,
    required this.index,
    required this.state,
    required this.onTap,
    required this.statusLabel,
    //
  });

  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: state == LectureStatesEnum.started.requestValue ? 16.h : 8.h,
        left: 8.w,
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 80.w,
          height: 26.h,
          decoration: BoxDecoration(
            color: changeLectureTypeCases(state, statusLabel).buttonColor,
            borderRadius: BorderRadius.circular(32.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
            child: Center(
              child: FittedBox(
                child: Text(
                  changeLectureTypeCases(state, statusLabel).buttonText,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
