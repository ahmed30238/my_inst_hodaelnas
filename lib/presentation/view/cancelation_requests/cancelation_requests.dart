import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CancelationRequests extends StatefulWidget {
  const CancelationRequests({super.key});

  @override
  State<CancelationRequests> createState() => _CancelationRequestsState();
}

class _CancelationRequestsState extends State<CancelationRequests>
    with SingleTickerProviderStateMixin {
  late CancelationRequestsCubit cubit;
  @override
  void initState() {
    cubit = context.read<CancelationRequestsCubit>();
    cubit.intitTabController(this);
    cubit.getCancelationRequests();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "طلبات الالغاء",
        leadingText: "عودة",
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: Column(
        children: [
          24.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              return CustomTabBar(
                controller: cubit.tabController!,
                tabs: List.generate(
                  cubit.tabs.length,
                  (index) {
                    bool isSelected = cubit.tabController?.index == index;
                    return Text(
                      cubit.tabs[index],
                      style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: isSelected
                              ? MainColors.blueTextColor
                              : MainColors.black),
                    );
                  },
                ),
              );
            },
          ),
          Expanded(
            child: BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                if (cubit.getCancelationRequestsLoader) {
                  return const CircularProgressIndicator.adaptive().center();
                }
                return TabBarView(
                controller: cubit.tabController,
                children: cubit.bodies,
              );
              },
            ),
          ),
        ],
      ),
    );
  }
}
