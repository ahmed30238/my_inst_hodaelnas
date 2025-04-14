import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/courses/courese_cubit.dart';
import 'package:eazifly/presentation/controller/courses/courese_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/participating_student_container.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_test_view.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_stats.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/model/persona_model.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseView extends StatefulWidget {
  const CourseView({super.key});

  @override
  State<CourseView> createState() => _CourseViewState();
}

class _CourseViewState extends State<CourseView>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    CoureseCubit.get(context).initController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      TimeTable(
        model: ProgramsCubit.get(context).getSessionsUsingProgramIdEntities,
      ),
       StudentTest(
        model: ProgramsCubit.get(context).getProgramQuizzesUsingProgramIdEntities,
      ),
      StatsArea(
        chartData: chartData,
        gradientColors: gradientColors,
      ),
    ];
    CoureseCubit cubit = CoureseCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "الرياضيات للصف السادس الإبتدائي",
        leadingText: "البرامج",
        isCenterTitle: true,
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          16.ph,
          const StudentStats(),
          16.ph,
          const ParticpatingStudentContainer(),
          16.ph,
          BlocBuilder<CoureseCubit, CoureseState>(
            builder: (context, state) {
              return CustomTabBar(
                controller: cubit.controller,
                tabs: List.generate(
                  cubit.tabs.length,
                  (index) {
                    bool isSelected = index == cubit.controller.index;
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
              );
            },
          ),
          8.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => screens[cubit.controller.index],
          ),
        ],
      ),
    );
  }
}
