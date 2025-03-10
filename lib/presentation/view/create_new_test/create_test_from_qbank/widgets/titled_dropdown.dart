import 'package:eazifly/core/component/custom_drop_down.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
class TitledDropDownField extends StatelessWidget {
  final String hintText;
  final String title;

  const TitledDropDownField({
    super.key,
    required this.hintText,
    required this.items,
    required this.title,
  });

  final List<DropdownMenuItem<Object>>? items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.blackText,
          ),
        ),
        8.ph,
        CustomizedDropdownWidget(
          hintText: hintText,
          // suffixIconWidget: const Icon(Icons.add),
          items: items,
          onChanged: (val) {},
        ),
      ],
    );
  }
}