import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/students_preferences/student_preferences_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper_methods/helper_methods.dart';
import '../../../../core/routes/paths.dart';
import '../../../controller/students_preferences/student_preferences_state.dart';

class StudentPreferencesView extends StatefulWidget {

  const StudentPreferencesView({
    super.key,
  });

  @override
  State<StudentPreferencesView> createState() => _StudentPreferencesViewState();
}

class _StudentPreferencesViewState extends State<StudentPreferencesView> {
  late StudentPreferencesCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<StudentPreferencesCubit>();
    cubit.getInstructorMaxGenderAge();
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
      body: BlocConsumer<StudentPreferencesCubit, StudentPreferencesState>(
        listener: (context, state) {
          if (state is GetInstructorMaxGenderAgeErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          if (state is GetInstructorMaxGenderAgeLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Male Section
                _buildGenderSection(
                  title: "تفضيلات الذكور",
                  items: cubit.malePreferencesList,
                ),

                16.ph,

                // Female Section
                _buildGenderSection(
                  title: "تفضيلات الإناث",
                  items: cubit.femalePreferencesList,
                ),

                24.ph,

                // Edit Button
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      RoutePaths.studentPreferencesEditPath,
                      arguments: cubit

                    );
                  },
                  icon: const Icon(Icons.edit),
                  label: Text(
                    "تعديل التفضيلات",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 16,
                      color: MainColors.onError,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MainColors.primary,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGenderSection({
    required String title,
    required List items,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: MainColors.inputFill,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: MainColors.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: MainTextStyle.boldTextStyle(
              fontSize: 18,
              color: MainColors.primary,
            ),
          ),
          12.ph,
          if (items.isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.h),
                child: Text(
                  "لا توجد تفضيلات محددة",
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ),
            )
          else
            ...List.generate(
              items.length,
                  (index) => Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: MainColors.background,
                    borderRadius: 8.cr,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: MainColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          "${index + 1}",
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 14,
                            color: MainColors.primary,
                          ),
                        ),
                      ),
                      16.pw,
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "من:",
                              style: MainTextStyle.regularTextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            8.pw,
                            Text(
                              items[index].from.text,
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 16,
                                color: MainColors.primary,
                              ),
                            ),
                            24.pw,
                            Text(
                              "إلى:",
                              style: MainTextStyle.regularTextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            8.pw,
                            Text(
                              items[index].to.text,
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 16,
                                color: MainColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}