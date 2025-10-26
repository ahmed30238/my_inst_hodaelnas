import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/context.dart';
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
  late final HomeNotificationCubit cubit;

  @override
  void initState() {
    cubit = HomeNotificationCubit.get(context);

    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.fetchNotifications(isInitial: true);
      cubit.scrollControllerMethod();
    });
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        isCenterTitle: true,
        mainTitle: lang.notifications,
        leadingText: lang.back,
        onLeadinTap: () => back(context),
      ),
      body: BlocBuilder(
        bloc: cubit,
        builder: (context, state) {
          log("${cubit.getNotificationsLoader}");
          if (cubit.getNotificationsLoader) {
            return const NotificationShimmerList();
          }

          if (state is NotificationError && cubit.notifications.isEmpty) {
            return Center(child: Text(lang.unknownError));
          }

          if (cubit.notifications.isEmpty) {
            return _buildEmptyState();
          }

          return ListView.builder(
            controller: cubit.scrollController,
            padding: EdgeInsets.only(top: 16.h),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              if (index >= cubit.notifications.length) {
                if (state is NotificationLoadingMore) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: const Center(child: CircularProgressIndicator()),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }

              final notificationItem = cubit.notifications[index];
              final createdAt = notificationItem.createdAt ?? DateTime.now();
              final formatted = formatDateTimeToYearMonthDayPlusHours(
                createdAt,
              );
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

  Widget _buildEmptyState() {
    var lang = context.loc!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 80.w,
            color: Colors.grey[400],
          ),
          SizedBox(height: 20.h),
          Text(
            lang.noNotifications,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            lang.noNotificationsFound,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
