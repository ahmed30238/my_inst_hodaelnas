import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/routes/router.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/language/applanuage_cubit.dart';
import 'package:eazifly/presentation/controller/language/applanuage_state.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // var land = context.loc!;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ApplanuageCubit()..getAppLang()),
        BlocProvider(create: (context) => LayoutCubit()),
        BlocProvider(create: (context) => ImprovementCubit()),
        // BlocProvider(create: (context) => HomeCubit()),
        // BlocProvider(
        //   create: (context) => QuestionsbankCubit(),
        // ),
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
                return  MaterialApp(
                  theme: ThemeData(
                    scaffoldBackgroundColor: MainColors.scaffoldWhite
                  ) ,
                  onGenerateRoute: AppRouter.onGenerateRoutes,
                  initialRoute: RoutePaths.improvementPath,
                  locale: const Locale("ar"),
                  supportedLocales: const [
                    Locale("ar"), // Arabic
                    Locale('en'), // English
                  ],
                  //                   supportedLocales: [
                  //   Locale('en'), // English
                  //   Locale('ar'), // Arabic
                  // ],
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
