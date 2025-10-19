import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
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
    var lang = context.loc!; // إضافة متغير lang
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        32.ph,
        CustomTextFormField(
          hintText: lang.searchHint, // استخدام المتغير lang
          filledColor: MainColors.inputFill,
          prefixIconWidget: const PrefixSearchFormField(),
          suffixIconWidget: const SuffixMenuFormField(),
        ),
        20.ph,
        ...List.generate(
          model.length,
              (index) => PersonaListTile(
            title: model[index].name,
            image: model[index].img,
            subTitleText: model[index].age,
            // model: model[index],
          ),
        ),
      ],
    );
  }
}