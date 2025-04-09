import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer_data.dart';
import 'package:flutter/material.dart';

class CustomDrawerWidget extends StatelessWidget {
  final DrawerListTileModel model;
  const CustomDrawerWidget({
    required this.model,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        model.iconWidget,
        8.pw,
        Text(
          model.lables,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: const Color(
              0xff07070D,
            ),
          ),
        ),
      ],
    );
  }
}
