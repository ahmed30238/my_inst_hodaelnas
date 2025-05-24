import 'dart:convert';
import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/cancel_session_bottom_sheet_widget.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_data_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_link_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecure_tabbar.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';

class LectureView extends StatefulWidget {
  final int sessionId;
  const LectureView({
    super.key,
    required this.sessionId,
  });

  @override
  State<LectureView> createState() => _LectureViewState();
}

class _LectureViewState extends State<LectureView>
    with TickerProviderStateMixin {
  late LectureCubit cubit;
  late StudentsCubit studentsCubit;
  late LoginDataModel loginData;
  // late SessionsDetailsDatumEntities model;

  fetchData() async {
    studentsCubit.initController(this);
    studentsCubit.initslidablecontroller(this);

    await studentsCubit.getUserFeedBack(3);

    await studentsCubit.getUserQuizzes(
      programId: 1,
      userId: 3,
    );
    await studentsCubit.getStudentAssignment(programId: 1, userId: 3);
  }

  @override
  void initState() {
    cubit = LectureCubit.get(context);
    studentsCubit = StudentsCubit.get(context);

    loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );
    fetchData();

    cubit.initController(this);
    log("${widget.sessionId}");
    cubit.getSessionDetails(sessionId: widget.sessionId);
    cubit.getCancelSessionReason();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "محاضرة رياضيات للصف السادس",
        leadingText: "المواعيد",
        isCenterTitle: true,
        leadingCustomWidth: 80.w,
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          10.ph,
          BlocBuilder(
            builder: (context, state) {
              var model = cubit.getSessionDetailsEntities?.data;

              if (model == null) {
                return const CircularProgressIndicator();
              }
              return LectureStats(
                horizontalPadding: 0,
                subscribedStudents: model.users?.length.toString() ?? "0",
                state: model.status ?? "",
              );
            },
            bloc: cubit,
          ),
          24.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              var model = cubit.getSessionDetailsEntities?.data;
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const LectureData(),
                  16.pw,
                  LectureLink(
                    state: model?.status ?? "",
                    url: "https://www.facebook.com/",
                  ),
                ],
              );
            },
          ),
          16.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              var model = cubit.getSessionDetailsEntities?.data;
              if (model == null) {
                return const LinearProgressIndicator();
              }
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: model.status != "ended"
                    ? Row(
                        children: [
                          CustomElevatedButton(
                            text: "الغاء المحاضرة",
                            borderColor: MainColors.blueTextColor,
                            onPressed: () async {
                              showModalSheet(
                                isFixedSize: true,
                                minHeight: 405.h,
                                context,
                                widget: BlocProvider.value(
                                  value: cubit,
                                  child: CancelSessionBottomSheetWidget(
                                      cubit: cubit),
                                ),
                              );
                            },
                            textStyle: MainTextStyle.mediumTextStyle(
                              fontSize: 14,
                              color: MainColors.blueTextColor,
                            ),
                            height: 42.h,
                            width: 123.w,
                            color: MainColors.white,
                            radius: 16.r,
                          ),
                          12.pw,
                          CustomElevatedButton(
                            width: 208.w,
                            text: "التوجهة الي المحاضرة",
                            onPressed: () => Navigator.pushNamed(
                              context,
                              RoutePaths.lectureDetailsView,
                            ),
                            height: 42.h,
                            color: MainColors.blueTextColor,
                            radius: 16.r,
                          ),
                        ],
                      )
                    : CustomElevatedButton(
                        text: "كتابة التقرير",
                        onPressed: () => Navigator.pushNamed(
                            context, RoutePaths.lectureReportView),
                        height: 42.h,
                        color: MainColors.blueTextColor,
                        radius: 16.r,
                      ),
              );
            },
          ),
          20.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              var model = cubit.getSessionDetailsEntities?.data;
              return StudentsChangeItem(
                studentName: model?.users?[0].userName ?? "",
                allStudentLength: model?.users?.length ?? 0,
                currentStudent: model?.users?.length ?? 0,
              );
            },
          ),
          1.ph,
          BlocBuilder<LectureCubit, LectureState>(
            builder: (context, state) {
              return LectureTabBar(cubit: cubit);
            },
          ),
          8.ph,
          BlocBuilder<LectureCubit, LectureState>(
            bloc: cubit,
            builder: (context, state) {
              return cubit.tabsView(context)[cubit.controller.index];
            },
          ),
          8.ph,
        ],
      ),
    );
  }
}
