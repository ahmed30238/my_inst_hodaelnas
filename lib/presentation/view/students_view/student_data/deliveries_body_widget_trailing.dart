import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveriesBodyWidgetTrailing extends StatelessWidget {
  final String state;
  final bool isDelivered;
  final String fullMark;
  final String studentMark;

  const DeliveriesBodyWidgetTrailing({
    super.key,
    this.isDelivered = false,
    required this.state,
    required this.fullMark,
    required this.studentMark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        isDelivered
            ? Row(
                children: [
                  const Icon(Icons.star, color: Colors.yellow),
                  4.pw,
                  Text(
                    " $fullMark / $studentMark ",
                    style: MainTextStyle.boldTextStyle(fontSize: 14),
                  ),
                ],
              )
            : 0.ph,
        4.ph,
        TextedContainer(
          text: deliveryState(state).text,
          textColor: deliveryState(state).textColor,
          containerColor: deliveryState(state).color,
          height: 30.h,
          radius: 32.r,
        ),
      ],
    );
  }
}
