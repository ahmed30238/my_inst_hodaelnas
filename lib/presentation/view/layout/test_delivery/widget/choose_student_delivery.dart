import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseStudentDelivery extends StatelessWidget {
  const ChooseStudentDelivery({super.key});

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "إختيار تسليمات طالب",
        leadingText: lang.exams,
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          32.ph,
          CustomTextFormField(
            hintText: lang.searchHint,
            prefixIconWidget: PrefixSearchFormField(),
            suffixIconWidget: SuffixMenuFormField(),
          ),
          20.ph,
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => InkWell(
              onTap: () => Navigator.pushNamed(
                context,
                RoutePaths.homeworkEvaluationPath,
              ),
              child: const PersonaListTile(
                title: "محمد عصام المليجي",
                image: "assets/images/persona.jpg",
                subTitleText: "Mohamed.mohamed@gmail.com",
              ),
            ),
            separatorBuilder: (context, index) => 0.ph,
            itemCount: 8,
          ),
        ],
      ),
    );
  }
}
