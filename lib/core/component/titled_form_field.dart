import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitledFormFieldItem extends StatelessWidget {
  final String titleText;
  final int? maxLines;
  final TextInputType? keyboardType;
  final Color? enTextColor;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final bool? enabled;
  final Widget? iconWidget;
  final String formfieldHintText;
  final String? formfieldEnText;
  final double? formFieldheight;
  final List<TextInputFormatter>? inputFormatters;
  final bool? isSecured;
  final bool absorbing;

  final Widget? suffIcon;
  const TitledFormFieldItem({
    this.controller,
    super.key,
    this.isSecured,
    this.enabled,
    this.keyboardType,
    this.validator,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.inputFormatters,
    this.enTextColor,
    required this.titleText,
    this.suffIcon,
    required this.formfieldHintText,
    this.formfieldEnText,
    this.formFieldheight,
    this.iconWidget,
    this.maxLines,
    this.absorbing = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              titleText,
              style: MainTextStyle.boldTextStyle(
                fontSize: 14,
                color: MainColors.onSecondary,
              ),
            ),
            8.pw,
            iconWidget ??
                Container(
                  height: 26.h,
                  width: 66.w,
                  decoration: BoxDecoration(
                    color: MainColors.surface,
                    borderRadius: BorderRadius.circular(
                      8.r,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "قيد المراجعة",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 11,
                        color: MainColors.primary,
                      ),
                    ),
                  ),
                )
          ],
        ),
        8.ph,
        AbsorbPointer(
          absorbing: absorbing,
          child: CustomTextFormField(
            isSecured: isSecured,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            enabledBorder: enabledBorder,
            focusedBorder: focusedBorder,
            border: border,
            enabled: enabled,
            controller: controller,
            validator: validator,
            maxLines: maxLines,
            hintText: formfieldHintText,
            suffixIconWidget: suffIcon ??
                Padding(
                  padding: EdgeInsets.only(left: 12.w),
                  child: Text(
                    formfieldEnText ?? '',
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: enTextColor ?? MainColors.onSurfaceVariant,
                    ),
                  ),
                ),
          ),
        ),
      ],
    );
  }
}
