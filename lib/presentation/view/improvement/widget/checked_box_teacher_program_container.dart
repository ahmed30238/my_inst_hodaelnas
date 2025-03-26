import 'package:eazifly/core/component/teacher_program_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_state.dart';
import 'package:eazifly/presentation/view/improvement/widget/adaptive_checkbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckedBoxTeacherProgramContainer extends StatelessWidget {
  final int index;
  const CheckedBoxTeacherProgramContainer({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BlocBuilder<ImprovementCubit, ImprovementState>(
          builder: (context, state) {
            var cubit = ImprovementCubit.get(context);
            return AdaptiveCheckBox(
              onChanged: (p0) {
                cubit.changeCheckBoxVal(index);
              },
              value: cubit.checked[index],
            );
          },
        ),
        2.pw,
        TeacherProgramContainer(
          index: index,
          onTap: () {},
        ),
      ],
    );
  }
}
