import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomContainerButton extends StatelessWidget {
  const CustomContainerButton({
    super.key,
    required this.index,
  });

  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: index == 0 ? 16.h : 8.h,
        left: 8.w,
      ),
      child: InkWell(
        onTap: () {
          print("tapped");
        },
        child: Container(
          width: index == 1 ? 122.w : 80.w,
          height: 26.h,
          decoration: BoxDecoration(
            color: changeLectureTypeCases("pending").buttonColor,
            borderRadius: BorderRadius.circular(32.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
            child: Center(
              child: FittedBox(
                child: Text(
                  changeLectureTypeCases("pending").buttonText,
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