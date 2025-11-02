import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SeparatorWidget extends StatelessWidget {
  const SeparatorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SeparatedWidget(
      dividerColor: MainColors.surfaceVariant,
      verticalPadding: 8.h,
    );
  }
}
