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

class StudentPreferencesEdit extends StatefulWidget {
  const StudentPreferencesEdit({super.key});

  @override
  State<StudentPreferencesEdit> createState() => _StudentPreferencesEditState();
}

class _StudentPreferencesEditState extends State<StudentPreferencesEdit> {
  late StudentPreferencesCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<StudentPreferencesCubit>();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "تعديل ${lang.studentPreferences}",
        leadingText: lang.back,
        onLeadinTap: () => back(context),
        isCenterTitle: true,
      ),
      body: BlocConsumer<StudentPreferencesCubit, StudentPreferencesState>(
        listener: (context, state) {
          if (state is UpdateInstructorMaxGenderAgeLoadingState) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) =>
                  const Center(child: CircularProgressIndicator()),
            );
          }

          if (state is UpdateInstructorMaxGenderAgeSuccessState) {
            Navigator.pop(context); // Close loading dialog
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("تم التحديث بنجاح"),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context); // Go back to view screen
          }

          if (state is UpdateInstructorMaxGenderAgeErrorState) {
            Navigator.pop(context); // Close loading dialog
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.easeIn,
                    margin: EdgeInsets.symmetric(horizontal: 16.h),
                    padding: EdgeInsets.all(16.r),
                    constraints: BoxConstraints(minHeight: 150.h),
                    decoration: BoxDecoration(
                      color: MainColors.inputFill,
                      borderRadius: 8.cr,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: CustomScrollView(
                      shrinkWrap: true,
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
                    ),
                  ),
                ),
              ),

              // Save Button
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: MainColors.inputFill,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: ElevatedButton(
                    onPressed: () {
                      bool hasEmptyFields = false;
                      for (var item in cubit.malePreferencesList) {
                        if (item.from.text.isEmpty || item.to.text.isEmpty) {
                          hasEmptyFields = true;
                          break;
                        }
                      }

                      for (var item in cubit.femalePreferencesList) {
                        if (item.from.text.isEmpty || item.to.text.isEmpty) {
                          hasEmptyFields = true;
                          break;
                        }
                      }

                      if (hasEmptyFields) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("يرجى ملء جميع الحقول"),
                            backgroundColor: Colors.orange,
                          ),
                        );
                        return;
                      }

                      cubit.updateInstructorMaxGenderAge();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MainColors.primary,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.save, color: Colors.white),
                        8.pw,
                        Text(
                          "حفظ التغييرات",
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 16,
                            color: MainColors.onError,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
