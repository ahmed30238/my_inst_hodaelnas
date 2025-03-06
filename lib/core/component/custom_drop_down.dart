import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomizedDropdownWidget<T> extends StatelessWidget {
  final String hintText;
  final String? Function(T? val)? validator;
  final void Function(T? val)? onChanged;
  final Color? borderColor;
  final T? initialValue;
  final List<DropdownMenuItem<T>>? items;
  final Widget? prefixIconWidget;
  final TextStyle? hintStyle;

  const CustomizedDropdownWidget({
    super.key,
    required this.hintText,
    this.validator,
    this.borderColor,
    this.initialValue,
    required this.items,
    required this.onChanged,
    this.prefixIconWidget,
    this.hintStyle,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      hint: Text(hintText),
      elevation: 3,
      value: initialValue,
      onChanged: onChanged,
      icon: Icon(
        Icons.keyboard_arrow_down,
        color: Colors.grey,
        
        size: 40.r,
      ),
      items: items,
      validator: validator,
      decoration: InputDecoration(
        prefixIcon: prefixIconWidget,
        // prefixIconConstraints: BoxConstraints(minHeight: 2.w, minWidth: 2.w),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: borderColor ?? Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(40.r),
        ),
        filled: true,
        fillColor: Colors.amber,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 20.h,
          vertical: 2.w,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40.r),
          borderSide: BorderSide(
            color: borderColor ?? Colors.transparent,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40.r),
          borderSide: BorderSide(
            color: borderColor ?? Colors.transparent,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40.r),
        ),
        // hintText: hintText,
        hintStyle: hintStyle ??
            MainTextStyle.boldTextStyle(
              fontSize: 15,
              // color: MainColors.formFieldTextColor,
            ),
      ),
    );
  }
}
