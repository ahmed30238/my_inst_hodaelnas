import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/core/component/teacher_report_bottom_sheet_design.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_cubit.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/participating_student_container.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_bottom_sheet.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_chat.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_data_modal_sheet.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_test_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/sudent_delivey_view.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_stats.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../domain/entities/general_entities/taps_entities/quiz_entities.dart';

class StudentDataView extends StatefulWidget {
  final int programId;
  const StudentDataView({super.key, required this.programId});

  @override
  State<StudentDataView> createState() => _StudentDataViewState();
}

class _StudentDataViewState extends State<StudentDataView>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    StudentDataCubit.get(context).initController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      TimeTable(
        model: HomePageCubit.get(context).model,
        scrollController: ScrollController(),
      ),
      StatsArea(
        chartData: chartData,
        gradientColors: gradientColors,
      ),
      StudentTest(
        model: GeneralQuizzesListEntity(),
      ),
      const StudentDeliveries(),
      const Text("Reports"),
      const Chat(),
    ];
    var cubit = StudentDataCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "نايف الجزائري",
        leadingText: "البرامج",
        isCenterTitle: true,
        leadingCustomWidth: 130.w,
        onLeadinTap: () => Navigator.pop(context),
        leadingIcon: Icons.arrow_back_ios,
        onTitleTapped: () => studentDataTitleBottomSheet(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                8.ph,
                InkWell(
                  onTap: () {
                    studentBottomSheet(context, cubit);
                  },
                  child: SizedBox(
                    height: 59.h,
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: PersonaListTile(
                        imageContainerHeight: 40.h,
                        imageContainerWidth: 56.w,
                        radius: 4.r,
                        trailingIcon: Icons.arrow_forward_ios,
                        trailingIconSize: 12.r,
                        title: "محمد عصام المليجي",
                        image: "assets/images/persona.jpg",
                        subTitleText: "Mohamed.mohamed@gmail.com",
                      ),
                    ),
                  ),
                ),
                16.ph,
                const StudentStats(),
                16.ph,
                ParticpatingStudentContainer(programId: widget.programId),
                16.ph,
                BlocBuilder<StudentDataCubit, StudentDataState>(
                  builder: (context, state) {
                    var cubit = StudentDataCubit.get(context);
                    return CustomTabBar(
                      tabs: List.generate(
                        cubit.tabs.length,
                        (index) {
                          bool isSelected = cubit.controller.index == index;
                          return Text(
                            cubit.tabs[index],
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 12,
                              color: isSelected
                                  ? MainColors.primary
                                  : MainColors.onSurfaceSecondary,
                            ),
                          );
                        },
                      ),
                      controller: cubit.controller,
                    );
                  },
                ),
                8.ph,
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) => screens[cubit.controller.index],
                )
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 16.h, bottom: 32.h),
            child: CustomElevatedButton(
              width: 121.w,
              height: 37.h,
              radius: 32.r,
              text: "تقديم شكوي",
              onPressed: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                  isDismissible: true,
                  useSafeArea: true,
                  constraints:
                      BoxConstraints(minHeight: 552.h, maxHeight: 552.h),
                  context: context,
                  builder: (context) => const TeacherReportBottomSheetDesign(),
                );
              },
              textSize: 14,
              color: MainColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
