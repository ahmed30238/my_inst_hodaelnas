import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomMaterialButton extends StatelessWidget {
  final String text;
  final double? width;
  final double? height;
  final double? radius;
  final Color? color;
  final Color? borderColor;
  final Color? textColor;
  final double? elevation;

  final VoidCallback onPressed;
  final double? textSize;

  const CustomMaterialButton({
    super.key,
    required this.text,
    this.radius,
    this.borderColor,
    required this.onPressed,
    this.elevation,
    this.textSize,
    this.color,
    this.textColor,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      minWidth: width ?? 0.w,
      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 12.w),
      height: height ?? 28.h,
      elevation: elevation ?? 0,
      color: color ?? MainColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius ?? 32.r),
        side: BorderSide(
          color: borderColor ?? Colors.transparent,
        ),
      ),
      onPressed: onPressed,
      child: Center(
        child: FittedBox(
          // fit: BoxFit.,
          child: Text(
            text,
            style: MainTextStyle.boldTextStyle(
              color: textColor ?? MainColors.primary,
              fontSize: textSize ?? 14,
            ),
          ),
        ),
      ),
    );
  }
}

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final double? width;
  final double? height;
  final double? borderWidth;
  final double? radius;
  final Widget? child;
  final double? textSize;
  final Function() onPressed;
  final Color? color;
  final Color? textColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final Color? disabledForegroundColor;
  final Color? disabledBackgroundColor;

  const CustomElevatedButton({
    super.key,
    required this.text,
    this.textColor,
    this.borderWidth,
    this.textStyle,
    this.textSize,
    required this.onPressed,
    this.child,
    this.borderColor,
    this.width,
    this.height,
    this.radius,
    this.color,
    this.foregroundColor,
    this.disabledBackgroundColor,
    this.disabledForegroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        // side: const BorderSide(color: MainColors.primaryColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            radius ?? 0.r,
          ),
          side: BorderSide(
              color: borderColor ?? MainColors.transparent,
              width: borderWidth ?? 1.w),
        ),
        foregroundColor: foregroundColor,
        disabledBackgroundColor: disabledBackgroundColor,
        disabledForegroundColor: disabledForegroundColor,
        backgroundColor: color ?? MainColors.inputFill,
        elevation: 0,
        fixedSize: Size(width ?? double.infinity,
            height ?? 47.h),
      ),
      child: child ??
          Center(
            child: Text(
              text,
              style: textStyle ??
                  MainTextStyle.boldTextStyle(
                    fontSize: textSize ?? 17,
                    color: textColor ?? Colors.white,
                  ),
            ),
          ),
    );
  }
}
