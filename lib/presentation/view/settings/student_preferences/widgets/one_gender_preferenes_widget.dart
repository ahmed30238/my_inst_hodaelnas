import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OneGenderPreferencesWidget extends StatelessWidget {
  final String gender;
  final VoidCallback onAddTap;
  final VoidCallback onRemoveTap;
  final TextEditingController fromController;
  final TextEditingController toController;

  const OneGenderPreferencesWidget({
    super.key,
    required this.gender,
    required this.onAddTap,
    required this.onRemoveTap,
    required this.fromController,
    required this.toController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        8.ph,
        Row(
          children: [
            Expanded(
              child: CustomTextFormField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                hintText: "من",
                controller: fromController,
                filledColor: MainColors.background,
              ),
            ),
            8.pw,
            Expanded(
              child: CustomTextFormField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                hintText: "الي",
                controller: toController,
                filledColor: MainColors.background,
              ),
            ),
            4.pw,
            GestureDetector(
              onTap: onAddTap,
              child: Icon(Icons.add_circle_outline, color: MainColors.primary),
            ),
            4.pw,
            GestureDetector(
              onTap: onRemoveTap,
              child: Icon(
                Icons.remove_circle_outline_rounded,
                color: MainColors.error,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
