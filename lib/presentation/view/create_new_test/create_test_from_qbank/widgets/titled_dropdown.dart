import 'package:eazifly/core/component/custom_drop_down.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';

class TitledDropDownField<T> extends StatelessWidget {
  final TextEditingController? controller;
  final String? Function(Object? value)? validator;
  final String hintText;
  final String title;
  final bool enabled;
  final T? initialValue;
  final void Function()? onTap;
  final void Function(Object?)? onChanged;

  const TitledDropDownField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
    required this.items,
    this.enabled = true,
    this.onChanged,
    required this.title,
    this.onTap,
    this.initialValue,
  });

  final List<DropdownMenuItem<T>>? items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.onSecondary,
          ),
        ),
        8.ph,
        CustomizedDropdownWidget<T>(
          initialValue: initialValue,
          controller: controller,
          enabled: enabled,
          onTap: onTap,
          hintText: hintText,
          validator: validator,
          items: items,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
