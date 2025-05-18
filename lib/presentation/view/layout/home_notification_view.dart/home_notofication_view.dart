import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_cubit.dart';
import 'package:eazifly/presentation/view/layout/home_notification_view.dart/widgets.dart/home_notification_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeNotificationView extends StatefulWidget {
  const HomeNotificationView({super.key});

  @override
  State<HomeNotificationView> createState() => _HomeNotificationViewState();
}

class _HomeNotificationViewState extends State<HomeNotificationView> {
  @override
  void initState() {
    super.initState();
    HomeNotificationCubit.get(context).fetchNotifications();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = HomeNotificationCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        isCenterTitle: true,
        mainTitle: "الاشعارات",
        leadingText: "عودة",
        onLeadinTap: () => back(context),
      ),
      body: BlocBuilder(
        bloc: cubit,
        builder: (context, state) {
          return ListView.builder(
            padding: EdgeInsets.only(
              top: 16.h,
            ),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              var notificationItem = cubit.notifications[index];
              return HomeNotificationItem(
                index: index,
                title: notificationItem.title ?? "",
                createdAt: "notificationItem.createdAt",
                message: notificationItem.message ?? "",
                onTap: () {},
              );
            },
            itemCount: cubit.notifications.length,
          );
        },
      ),
    );
  }
}
