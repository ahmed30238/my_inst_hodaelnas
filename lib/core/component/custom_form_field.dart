import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextFormField extends StatelessWidget {
  final Widget? prefixIconWidget;
  final String hintText;
  final String? suffixText;
  final String? prefixText;
  final int? maxLines;
  final int? minLines;
  final Widget? suffixIconWidget;
  final Color? filledColor;
  final Color? borderColor;
  final bool? enabled;
  final VoidCallback? onSuffixPressed;
  final String? Function(String? val)? validator;
  final bool? filled;
  final IconData? suffixIcon;
  final TextEditingController? controller;
  final bool? isSecured;
  final TextInputType? keyboardType;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? disabledBorder;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final Function(String value)? onChanged;
  final Function(String value)? onFieldSubmitted;

  const CustomTextFormField({
    required this.hintText,
    this.onChanged,
    this.suffixText,
    this.prefixText,
    this.focusNode,
    this.keyboardType,
    this.onFieldSubmitted,
    this.validator,
    this.onSuffixPressed,
    this.suffixIcon,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.disabledBorder,
    this.maxLines,
    this.minLines,
    this.borderColor,
    this.isSecured,
    this.suffixIconWidget,
    this.prefixIconWidget,
    this.enabled,
    this.filled,
    this.controller,
    this.inputFormatters,
    this.filledColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      inputFormatters: inputFormatters,
      keyboardType: keyboardType,
      maxLines: maxLines,
      minLines: minLines,
      validator: validator,
      obscureText: isSecured ?? false,
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: MainTextStyle.boldTextStyle(
          fontSize: 12,
          color: MainColors.onSurfaceVariant,
        ),
        suffixText: suffixText ?? "",
        suffixStyle: MainTextStyle.boldTextStyle(
          fontSize: 12,
          color: MainColors.onSurfaceVariant,
        ),
        prefixText: prefixText ?? "",
        prefixStyle: MainTextStyle.boldTextStyle(
          fontSize: 12,
          color: MainColors.onSurfaceVariant,
        ),
        suffixIconConstraints: BoxConstraints(
          minHeight: 2.h,
          minWidth: 2.w,
        ),
        prefixIconConstraints: BoxConstraints(
          minHeight: 2.h,
          minWidth: 2.w,
        ),
        disabledBorder: disabledBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5.w,
                color: MainColors.outline,
              ),
              borderRadius: BorderRadius.circular(
                12.r,
              ),
            ),
        prefixIcon: prefixIconWidget,
        suffixIcon: suffixIconWidget ??
            (suffixIcon != null
                ? IconButton(
                    icon: Icon(suffixIcon),
                    onPressed: onSuffixPressed,
                  )
                : null),
        contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 9.w),
        enabledBorder: enabledBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5.w,
                color: MainColors.outline,
              ),
              borderRadius: BorderRadius.circular(
                12.r,
              ),
            ),
        enabled: enabled ?? true,
        filled: filled ?? true,
        fillColor: filledColor ?? MainColors.inputFill,
        border: border ??
            OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5.w,
              ),
              borderRadius: BorderRadius.circular(
                12.r,
              ),
            ),
        focusedBorder: focusedBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5.w,
                color: borderColor ?? MainColors.surfaceVariant,
              ),
              borderRadius: BorderRadius.circular(
                12.r,
              ),
            ),
      ),
    );
  }
}
