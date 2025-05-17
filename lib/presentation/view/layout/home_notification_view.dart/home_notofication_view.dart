import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/view/layout/home_notification_view.dart/widgets.dart/home_notification_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeNotificationView extends StatelessWidget {
  const HomeNotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        isCenterTitle: true,
        mainTitle: "الاشعارات",
        leadingText: "عودة",
        onLeadinTap: () => back(context),
      ),
      body: ListView.builder(
        padding: EdgeInsets.only(
          top: 16.h,
        ),
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) => HomeNotificationItem(
          onTap: () {},
        ),
        itemCount: 12,
      ),
    );
  }
}
