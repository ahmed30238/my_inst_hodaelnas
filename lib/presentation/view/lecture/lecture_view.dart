import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_loading_shimmer.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_view_list_view.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureView extends StatefulWidget {
  final int sessionId;

  const LectureView({super.key, required this.sessionId});

  @override
  State<LectureView> createState() => _LectureViewState();
}

class _LectureViewState extends State<LectureView>
    with TickerProviderStateMixin {
  late LectureCubit cubit;
  late StudentsCubit studentsCubit;
  late CancelationRequestsCubit cancelationCubit;
  // late ActivitiesCubit activitiesCubit;

  @override
  void initState() {
    super.initState();
    cubit = LectureCubit.get(context);
    cancelationCubit = context.read<CancelationRequestsCubit>();
    studentsCubit = context.read<StudentsCubit>();
    // activitiesCubit = context.read<ActivitiesCubit>();
    _initializeSession();
  }

  Future<void> _initializeSession() async {
    try {
      await cubit.getSessionDetails(sessionId: widget.sessionId);

      cubit.fillUserId(cubit.usersList[cubit.userIndex].id ?? -1);
      log("user id is ${cubit.usersList[cubit.userIndex].id ?? -1}");

      cubit.initController(vsync: this, sessionId: widget.sessionId);

      bool isStarted =
          cubit.getSessionDetailsEntities?.data?.status?.key ==
          LectureStatesEnum.started.requestValue;

      await cancelationCubit.getCancelationRequests();
      if (mounted) {
        cubit.usersPageViewController.jumpToPage(
          cubit.userIndex,
          // duration: const Duration(milliseconds: 300),
          // curve: Curves.easeInOut,
        );
      }

      await Future.wait([
        Future.delayed(Duration.zero, () async {
          if (isStarted) {
            cubit.getSessionContentUsingSessionId(sessionId: widget.sessionId);
          } else {
            cubit.getCancelSessionReason();
            await cubit.getAllActivityFoldersInLecture();
            cubit.ensureTabInitialized(widget.sessionId, cubit.currentProgramId);
          }
        }),
      ]);
    } catch (e) {
      log("Error initializing session: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight.h),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => cubit.getSessionDetailsLoading
              ? CustomAppBar(mainTitle: '', leadingText: '')
              : CustomAppBar(
                  mainTitle:
                      cubit.getSessionDetailsEntities?.data?.programTitle ?? "",
                  leadingText: lang.schedule,
                  isCenterTitle: true,
                  leadingCustomWidth: 90.w,
                  onLeadinTap: () {
                    cubit.resetSessionDetails();
                    back(context);
                  },
                ),
        ),
      ),
      body: BlocBuilder<LectureCubit, LectureState>(
        builder: (context, state) {
          if (cubit.getSessionDetailsLoading) {
            return const LectureInitialShimmer();
          }
          
          if (cubit.usersList.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          
          return PageView.builder(
            controller: cubit.usersPageViewController,
            onPageChanged: (value) {
              cubit.updateUserIndex(value);
            },
            itemBuilder: (context, index) {
              return LectureViewListView(
                cubit: cubit,
                sessionId: widget.sessionId,
                studentsCubit: studentsCubit,
              );
            },
            itemCount: cubit.usersList.length,
          );
        },
      ),
    );
  }
}

