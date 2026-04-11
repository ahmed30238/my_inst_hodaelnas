import 'package:eazifly/core/fire_base_helper/notification_service.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/routes/router.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/crash_test_controller/crashtest_cubit.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/language/applanuage_cubit.dart';
import 'package:eazifly/presentation/controller/language/applanuage_state.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/lang/app_localizations.dart';
import 'dart:developer' as developer;

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _handlePendingNotification();
    });
  }

  void _handlePendingNotification() {
    final notificationService = NotificationService.instance;
    if (notificationService.isAppLaunchedFromNotification()) {
      developer.log('[MyApp] App launched from notification, checking pending navigation');
      
      final pendingMessage = notificationService.getPendingMessage();
      if (pendingMessage != null) {
        final type = pendingMessage.data['type'];
        
        switch (type) {
          case 'chat':
            final chatId = pendingMessage.data['chat_id'];
            final otherUserName = pendingMessage.data['other_user_name'];
            final otherUserAvatar = pendingMessage.data['other_user_avatar'];
            final String? otherUserIdStr = pendingMessage.data['other_user_id'];
            final int? otherUserId = otherUserIdStr != null ? int.tryParse(otherUserIdStr) : null;
            
            if (chatId != null) {
              NavigationHelper.navigateToChat(
                chatId: int.tryParse(chatId) ?? 0,
                otherUserName: otherUserName,
                otherUserAvatar: otherUserAvatar,
                otherUserId: otherUserId,
              );
            }
            break;
          case 'session':
          case 'lecture':
            final sessionId = pendingMessage.data['session_id'];
            if (sessionId != null) {
              NavigationHelper.navigateToLecture(sessionId: int.tryParse(sessionId) ?? 0);
            }
            break;
          case 'report':
            final reportId = pendingMessage.data['report_id'];
            if (reportId != null) {
              NavigationHelper.navigateToReport(reportId: int.tryParse(reportId) ?? 0);
            }
            break;
          default:
            NavigationHelper.navigateToNotifications();
        }
        
        notificationService.clearPendingNotification();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AppLanguageCubit()..getAppLang()),
        BlocProvider.value(value: sl<TestsAndDeliveryCubit>()),
        BlocProvider(create: (context) => LayoutCubit()),
        BlocProvider.value(value: sl<ChatsCubit>()),
        BlocProvider(create: (context) => ImprovementCubit()),
        BlocProvider(create: (context) => sl<CrashtestCubit>()),
        BlocProvider(
          create: (context) => HomeNotificationCubit(
            getLatestNotificationsUseCase: sl(),
            readNotificationUsecase: sl(),
          ),
        ),
        BlocProvider.value(value: sl<HomePageCubit>()),
        BlocProvider(
          create: (context) => WorkingScheduleCubit(
            getAvalabilityUsecase: sl(),
            destroyAvailabilityTimeUsecase: sl(),
            instructorAvailabilityUsecase: sl(),
          ),
        ),
        BlocProvider(
          create: (context) => ProgramsCubit(getProgramsUseCase: sl()),
        ),
        BlocProvider.value(value: sl<LectureCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        useInheritedMediaQuery: true,
        builder: (context, child) => GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus!.unfocus(),
          child: BlocBuilder<AppLanguageCubit, ApplanuageState>(
            builder: (context, state) {
              if (state is AppLanguageCurrentState) {
                return MaterialApp(
                  navigatorObservers: [navigatorObservers],
                  navigatorKey: navKey,
                  onGenerateRoute: AppRouter.onGenerateRoutes,
                  theme: ThemeData(
                    scaffoldBackgroundColor: MainColors.surface2,
                  ),
                  initialRoute: RoutePaths.splashScreen,
                  locale: Locale(state.locale),
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates: AppLocalizations.localizationsDelegates,
                  debugShowCheckedModeBanner: false,
                  title: 'هدى للناس معلم',
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}