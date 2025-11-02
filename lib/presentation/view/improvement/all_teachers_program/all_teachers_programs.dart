import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:flutter/material.dart';

class AllTeachersProgramsView extends StatelessWidget {
  const AllTeachersProgramsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "نايف الجزائري",
        leadingText: "البرامج",
        isCenterTitle: true,
        onLeadinTap: () => Navigator.pop(context),
        leadingIcon: Icons.arrow_back_ios,
        // onTitleTapped: () => studentDataTitleBottomSheet(context),
      ),
    );
  }
}
