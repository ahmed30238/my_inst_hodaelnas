import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/model/persona_model.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentChosenAnswer extends StatelessWidget {
  const StudentChosenAnswer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        32.ph,
        CustomTextFormField(
          hintText: " أكتب للبحث",
          filledColor: MainColors.veryLightGrayFormField,
          prefixIconWidget: const PrefixSearchFormField(),
          suffixIconWidget: Padding(
            padding: EdgeInsets.only(left: 17.w),
            child: const Icon(
              Icons.menu,
              color: MainColors.grayTextColors,
            ),
          ),
        ),
        20.ph,
        ...List.generate(
          model.length,
          (index) => PersonaListTile(
            model: model[index],
          ),
        ),
      ],
    );
  }
}
