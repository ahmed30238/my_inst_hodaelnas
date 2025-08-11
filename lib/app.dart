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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyApp extends StatelessWidget {
  // final HomeNotificationCubit notificationCubit;
  // final ChatsCubit chatsCubit;
  const MyApp({
    // required this.notificationCubit,
    // required this.chatsCubit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ApplanuageCubit()..getAppLang()),
        BlocProvider.value(
          value: sl<TestsAndDeliveryCubit>(),
        ),
        BlocProvider(create: (context) => LayoutCubit()),
        BlocProvider.value(value: sl<ChatsCubit>()),
        BlocProvider(create: (context) => ImprovementCubit()),
        BlocProvider(create: (context) => sl<CrashtestCubit>()),
        BlocProvider(
          create: (context) => HomeNotificationCubit(
            getLatestNotificationsUsecase: sl(),
            readNotificationUsecase: sl(),
          ),
        ),
        BlocProvider(
            create: (context) => HomePageCubit(
                  getMySessionsUsecase: sl(),
                  updateFcmTokenUsecase: sl(),
                  checkChatUsecase: sl(),
                  changeSessionStatusUsecase: sl(),
                  // postCancelSessionUsecase: sl(),
                  getProgramQuestionUsecase: sl(),
                )),
        BlocProvider(
            create: (context) => WorkingScheduleCubit(
                  getAvalabilityUsecase: sl(),
                  destroyAvailabilityTimeUsecase: sl(),
                  instructorAvailabilityUsecase: sl(),
                )),
        BlocProvider(
            create: (context) => ProgramsCubit(
                  getProgramsUseCase: sl(),
                )),
        BlocProvider(
          create: (context) => LectureCubit(
            getSessionAssignmentUsecase: sl(),
            getCancelSessionReasonUsecase: sl(),
            getProgramQuizzesUsingProgramIdUsecase: sl(),
            getSessionsUsingProgramIdUsecase: sl(),
            getSessionReportsUsecase: sl(),
            postCancelSessionUsecase: sl(),
            getSessionDetailsUsecase: sl(),
            getUserFeedbackUsecase: sl(),
          ),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        useInheritedMediaQuery: true,
        builder: (context, child) => GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus!.unfocus(),
          child: BlocBuilder<ApplanuageCubit, ApplanuageState>(
            builder: (context, state) {
              if (state is AppLanguageCurrentState) {
                // var langCubit = ApplanuageCubit().get(context);
                return MaterialApp(
                  navigatorObservers: [navigatorObservers],
                  navigatorKey: navKey,

                  theme: ThemeData(
                    scaffoldBackgroundColor: MainColors.scaffoldWhite,
                  ),
                  onGenerateRoute: AppRouter.onGenerateRoutes,
                  initialRoute: RoutePaths.splashScreen,
                  locale: const Locale("ar"),
                  supportedLocales: const [
                    Locale("ar"),
                    Locale('en'),
                  ],
                  localizationsDelegates: const [
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],

                  // localizationsDelegates:
                  //     AppLocalizations.localizationsDelegates,
                  // supportedLocales: AppLocalizations.supportedLocales,
                  debugShowCheckedModeBanner: false,
                  title: 'Flutter Demo',
                  // home: Layout(),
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
// TODO => friday and staurday 8/8 and 9/8
// register user + make sure chat working well after changing app name and reintegrate with firebase 
// forget password + reset password (done)
// update colors (done)
// filter my programs to show only published programs (done)
// make flashcard app
// integrate user app with shorebird (done)
