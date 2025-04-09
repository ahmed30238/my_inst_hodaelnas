import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/view/improvement/widget/choose_teacher_program_bottom_sheet.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SupervisionReportsView extends StatelessWidget {
  const SupervisionReportsView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: 10,
      itemBuilder: (context, index) => InkWell(
        onTap: () => showModalSheet(
          context,
          widget: const ChooseTeacherProgramBottomSheet(),
        ),
        child: PersonaListTile(
          title: "محمد عصام المليجي",
          image: "assets/images/persona.jpg",
          subTitleText: "Mohamed.mohamed@gmail.com",
          radius: 16.r,
        ),
      ),
    );
  }
}
