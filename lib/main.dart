import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/routes/router.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/language/applanuage_cubit.dart';
import 'package:eazifly/presentation/controller/language/applanuage_state.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator().init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  GetMySessionsUsecase(baseRepository: sl()).call(parameter: NoParameter());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // var lang = context.loc!;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ApplanuageCubit()..getAppLang()),
        BlocProvider(create: (context) => LayoutCubit()),
        BlocProvider(create: (context) => ImprovementCubit()),
        BlocProvider(create: (context) => ChatsCubit()),
        BlocProvider(create: (context) => StudentsCubit()),
        BlocProvider(create: (context) => WorkingScheduleCubit()),
        BlocProvider(create: (context) => LectureCubit()),
        // BlocProvider(create: (context) => StatisticsCubit()),
        // BlocProvider(create: (context) => HomeCubit()),
        // BlocProvider(create: (context) => QuestionsbankCubit()),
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
                  theme: ThemeData(
                    scaffoldBackgroundColor: MainColors.scaffoldWhite,
                  ),
                  onGenerateRoute: AppRouter.onGenerateRoutes,
                  initialRoute: RoutePaths.layoutPath,
                  locale: const Locale("ar"),
                  supportedLocales: const [
                    Locale("ar"), // Arabic
                    Locale('en'), // English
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
