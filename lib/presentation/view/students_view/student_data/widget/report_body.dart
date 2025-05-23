import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/report_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';

class ReportBody extends StatelessWidget {
  const ReportBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => ReportItem(
        onTap: () => Navigator.pushNamed(context,RoutePaths.lectureReportDetailsView),
      ),
      separatorBuilder: (context, index) => const SeparatedWidget(),
      itemCount: 4,
    );
  }
}
