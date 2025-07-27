import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/report_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';

class ReportBody extends StatelessWidget {
  final List<String> date;
  final List<String> title;
  final List<String> description;
  // final List<String> note;
  final int length;
  const ReportBody({
    super.key,
    required this.date,
    required this.title,
    required this.description,
    required this.length,
    // required this.note,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => ReportItem(
        description: description[index],
        title: title[index],
        // note: note[index],
        onTap: () =>
            Navigator.pushNamed(context, RoutePaths.lectureReportDetailsView),
      ),
      separatorBuilder: (context, index) => const SeparatedWidget(),
      itemCount: length,
    );
  }
}
