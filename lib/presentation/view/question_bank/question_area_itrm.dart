import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionAreaItem extends StatelessWidget {
  final String qText;
  final String? Function(String? value)? validator;
  final TextEditingController controller;
  final bool? enabled;
  final double? minHeight;
  const QuestionAreaItem({
    required this.qText,
    required this.controller,
    this.validator,
    this.enabled = false,
    this.minHeight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1.w,
      child: Container(
        padding: EdgeInsets.all(10.r),
        width: double.infinity,
        constraints: BoxConstraints(
          minHeight: minHeight ?? 44.h,
        ),
        decoration: const BoxDecoration(
          color: MainColors.veryLightGrayFormField,
        ),
        child: CustomTextFormField(
          controller: controller,
          validator: validator,
          hintText: qText,
          borderColor: MainColors.transparentColor,
          enabledBorder: null,
          border: null,
          disabledBorder: null,
          focusedBorder: null,
          enabled: enabled,
        ),
      ),
    );
  }
}
