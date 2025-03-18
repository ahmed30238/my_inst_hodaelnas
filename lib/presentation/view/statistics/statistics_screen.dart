import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/statistics/statistics_cubit.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:eazifly/presentation/view/statistics/widgets/lower_double_containers.dart';
import 'package:eazifly/presentation/view/statistics/widgets/upper_double_containers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

LinearGradient gradientColors = LinearGradient(
  colors: [
    Color(0xff00E096).withOpacity(.33),
    Color(0xff00E096).withOpacity(.66),
  ],
  // stops: stops,
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    StatisticsCubit.get(context).initController(this);
    super.initState();
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    var cubit = StatisticsCubit.get(context);
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      appBar: MainAppBar(
        rightNoification: false,
        leadingTitle: "الإحصائيات",
        isCentered: true,
        onDrawerTap: () => _scaffoldKey.currentState!.openDrawer(),
        customactions: const [],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const UpperDoubleContainerRow(),
          12.ph,
          const LowerDoubleContainerRow(),
          24.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => CustomTabBar(
              controller: cubit.controller,
              tabs: List.generate(
                cubit.tabs.length,
                (index) {
                  bool isSelected = cubit.controller.index == index;
                  return Text(
                    cubit.tabs[index],
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? MainColors.blueTextColor
                          : MainColors.grayTextColors,
                    ),
                  );
                },
              ),
            ),
          ),
          10.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => cubit.screens[cubit.controller.index],
          ),
        ],
      ),
    );
  }
}
