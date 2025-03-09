import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/improvement/widget/adaptive_checkbox.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/model/persona_model.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CheckedBoxListTileItem extends StatelessWidget {
  final dynamic Function(bool?)? onChanged;
  final bool value;
  const CheckedBoxListTileItem({
    super.key,
    required this.onChanged,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72.h,
      child: Row(
        children: [
          AdaptiveCheckBox(
            value: value,
            onChanged: onChanged,
          ),
          2.pw,
          Expanded(
            child: PersonaListTile(
              imageContainerWidth: 59.w,
              titleFontSize: 14,
              subTitle: 0.ph,
              model: model[1],
            ),
          ),
        ],
      ),
    );
  }
}