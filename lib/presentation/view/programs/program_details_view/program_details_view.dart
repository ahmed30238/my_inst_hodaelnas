import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_cubit.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/participating_student_container.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_stats.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProgramDetailsView extends StatefulWidget {
  final int programId;

  const ProgramDetailsView({super.key, required this.programId});

  @override
  State<ProgramDetailsView> createState() => _ProgramDetailsViewState();
}

class _ProgramDetailsViewState extends State<ProgramDetailsView>
    with SingleTickerProviderStateMixin {
  late ProgramDetailsCubit cubit;

  Future<void> fetch() async {
    await cubit.getSessionsUsingProgramId(
      programId: widget.programId,
      context: context,
    );
  }

  @override
  void initState() {
    cubit = ProgramDetailsCubit.get(context);
    cubit.initController(this, widget.programId);
    cubit.getProgramDetails(programId: widget.programId, context: context);
    fetch();
    cubit.programSessionsScrollController.addListener(_scrollListener);

    super.initState();
  }

  void _scrollListener() {
    if (cubit.programSessionsScrollController.position.pixels >=
        cubit.programSessionsScrollController.position.maxScrollExtent * 0.8) {
      cubit.loadMoreSessions(context: context, programId: widget.programId);
    }
  }

  @override
  void dispose() {
    cubit.programSessionsScrollController.removeListener(_scrollListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomAppBar(
            mainTitle: cubit.getProgramDetailsEntities?.data?.title ?? "",
            leadingText: lang.programs,
            isCenterTitle: true,
            leadingIcon: Icons.arrow_back_ios,
            onLeadinTap: () => Navigator.pop(context),
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          16.ph,
          const StudentStats(horizontalPadding: 0),
          16.ph,
          ParticpatingStudentContainer(programId: widget.programId),
          16.ph,
          BlocBuilder<ProgramDetailsCubit, ProgramDetailsState>(
            builder: (context, state) {
              return CustomTabBar(
                controller: cubit.controller,
                tabs: List.generate(cubit.tabs(context).length, (index) {
                  bool isSelected = index == cubit.controller.index;
                  return Text(
                    cubit.tabs(context)[index],
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? MainColors.primary
                          : MainColors.onSurfaceSecondary,
                    ),
                  );
                }),
              );
            },
          ),
          8.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              if (cubit.getSessionsUsingProgramIdLoader) {
                return const LectureTimeTableShimmer();
              }
              if (cubit.controller.index == 1 &&
                  cubit.getProgramQuizzesUsingProgramIdLoader) {
                return const LectureTimeTableShimmer();
              }
              return SizedBox(
                height: cubit.controller.index == 2 ? 500.h : 400.h,
                child: cubit.screens(context)[cubit.controller.index],
              );
            },
          ),
        ],
      ),
    );
  }
}
