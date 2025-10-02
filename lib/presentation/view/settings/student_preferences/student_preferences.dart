import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/students_preferences/student_preferences_cubit.dart';
import 'package:eazifly/presentation/view/settings/student_preferences/widgets/one_gender_preferenes_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper_methods/helper_methods.dart';
import '../../../controller/students_preferences/student_preferences_state.dart';

class StudentPreferences extends StatefulWidget {
  const StudentPreferences({super.key});

  @override
  State<StudentPreferences> createState() => _StudentPreferencesState();
}

class _StudentPreferencesState extends State<StudentPreferences> {
  late StudentPreferencesCubit cubit;

  @override
  void initState() {
    cubit = context.read<StudentPreferencesCubit>();
    super.initState();
    cubit.fillMalePreferences(1);
    cubit.fillFemalePreferences(1);
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: lang.studentPreferences,
        leadingText: lang.back,
        onLeadinTap: () => back(context),
        isCenterTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            16.ph,
            Container(
              padding: EdgeInsets.all(16.r),
              height: 408.h,
              width: double.infinity,
              decoration: BoxDecoration(color: MainColors.onTertiary),
              child:
                  BlocBuilder<StudentPreferencesCubit, StudentPreferencesState>(
                    builder: (context, state) {
                      return CustomScrollView(
                        slivers: [
                          SliverToBoxAdapter(
                            child: Text(
                              "ذكور",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 14,
                                color: MainColors.primary,
                              ),
                            ),
                          ),
                          SliverList(
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              return AnimatedSize(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                child: TweenAnimationBuilder<double>(
                                  duration: const Duration(milliseconds: 400),
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  curve: Curves.easeOutCubic,
                                  builder: (context, value, child) {
                                    return Transform.translate(
                                      offset: Offset((1 - value) * 50, 0),
                                      child: Opacity(
                                        opacity: value,
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: OneGenderPreferencesWidget(
                                    fromController:
                                    cubit.malePreferencesList[index].from,
                                    toController:
                                    cubit.malePreferencesList[index].to,
                                    gender: "ذكور",
                                    onAddTap: () {
                                      cubit.incrementMalePreferences();
                                    },
                                    onRemoveTap: () {
                                      cubit.removeSpecificMaleItem(index);
                                    },
                                  ),
                                ),
                              );
                            }, childCount: cubit.malePreferencesList.length),
                          ),

                          SliverToBoxAdapter(child: 12.ph),
                          SliverToBoxAdapter(
                            child: Text(
                              "إناث",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 14,
                                color: MainColors.primary,
                              ),
                            ),
                          ),
                          SliverList(
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              return AnimatedSize(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                child: TweenAnimationBuilder<double>(
                                  duration: const Duration(milliseconds: 400),
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  curve: Curves.easeOutCubic,
                                  builder: (context, value, child) {
                                    return Transform.translate(
                                      offset: Offset((1 - value) * 50, 0),
                                      child: Opacity(
                                        opacity: value,
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: OneGenderPreferencesWidget(
                                    fromController:
                                        cubit.femalePreferencesList[index].from,
                                    toController:
                                        cubit.femalePreferencesList[index].to,
                                    gender: "إناث",
                                    onAddTap: () {
                                      cubit.incrementFemalePreferences();
                                    },
                                    onRemoveTap: () {
                                      log("index is $index");
                                      cubit.removeSpecificFemaleItem(index);
                                    },
                                  ),
                                ),
                              );
                            }, childCount: cubit.femalePreferencesList.length),
                          ),
                        ],
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
