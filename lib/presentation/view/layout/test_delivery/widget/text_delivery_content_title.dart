import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/assignment_status_widget.dart';
import 'package:flutter/material.dart';

class TestAndDeliveryContentTitleLine extends StatelessWidget {
  final String titleText;
  final String status;
  const TestAndDeliveryContentTitleLine({
    super.key,
    required this.titleText,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            titleText,
            overflow: TextOverflow.ellipsis,
            style: MainTextStyle.boldTextStyle(fontSize: 14),
          ),
        ),
        AssignmentStatus(
          status: status,
        )
      ],
    );
  }
}


