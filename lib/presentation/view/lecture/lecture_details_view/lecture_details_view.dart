import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/lecture/lecture_details_view/widget/lecture_data_plus_link.dart';
import 'package:eazifly/presentation/view/lecture/lecture_details_view/widget/row_buttons.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureDetailsView extends StatelessWidget {
  const LectureDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;

    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: lang.mathLectureGradeSix,
        leadingText: lang.schedule,
        leadingCustomWidth: 80.w,
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          24.ph,
          const LectureStats(
            sessionDuration: "30",
            horizontalPadding: 0,
            studentImage: [""],
            subscribedStudents: "45",
            state: "pending",
          ),
          12.ph,
          const LectureDataPlusLinkRow(),
          const Spacer(),
          const RowButtons(),
          48.ph,
        ],
      ),
    );
  }
}
