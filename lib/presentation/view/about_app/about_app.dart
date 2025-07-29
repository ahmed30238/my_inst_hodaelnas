import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';

class AboutApp extends StatelessWidget {
  const AboutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "عن التطبيق",
        leadingText: "عودة",
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "About App",
            style: MainTextStyle.boldTextStyle(fontSize: 16),
          ).center(),
        ],
      ),
    );
  }
}
