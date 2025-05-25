import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_cubit.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_state.dart';
import 'package:eazifly/presentation/view/layout/home_notification_view.dart/widgets.dart/home_notification_item.dart';
import 'package:eazifly/presentation/view/layout/home_notification_view.dart/widgets.dart/home_notification_shimmer.dart';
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
    HomeNotificationCubit.get(context).fetchNotifications(isInitial: true);
    HomeNotificationCubit.get(context).scrollControllerMethod();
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
          if (cubit.getNotificationsLoader) {
            // Show full screen loader for initial load
            return const NotificationShimmerList();
          }

          if (state is NotificationError && cubit.notifications.isEmpty) {
            // Show error UI when there's an error and no notifications
            return ErrorWidget(
              // ignore: unnecessary_type_check
              'Unknown error',

              // onRetry: () => cubit.fetchNotifications(
              //   isInitial: true,
              // ),
            );
          }

          return ListView.builder(
            controller: cubit.scrollController,
            padding: EdgeInsets.only(top: 16.h),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              if (index >= cubit.notifications.length) {
                // Show loader at the bottom when loading more
                if (state is NotificationLoadingMore) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: const Center(child: CircularProgressIndicator()),
                  );
                } else {
                  return const SizedBox.shrink(); // Hide when not loading
                }
              }

              final notificationItem = cubit.notifications[index];
              final createdAt = notificationItem.createdAt ?? DateTime.now();
              final formatted = formatDateTime(createdAt);
              return HomeNotificationItem(
                index: index,
                isRead: cubit.isRead[index],
                title: notificationItem.title ?? "",
                createdAt: formatted,
                message: notificationItem.message ?? "",
                onTap: () => cubit.readNotification(index, context),
              );
            },
            itemCount: cubit.notifications.length + (cubit.hasMore ? 1 : 0),
          );
        },
      ),
    );
  }
}
