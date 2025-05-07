import 'dart:convert';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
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
  final bool? isFinishedLecture;

  const LectureView({
    super.key,
    this.isFinishedLecture,
  });

  @override
  State<LectureView> createState() => _LectureViewState();
}

class _LectureViewState extends State<LectureView>
    with TickerProviderStateMixin {
  late LoginDataModel loginData;
  fetchData() async {
    StudentsCubit.get(context).initController(this);
    StudentsCubit.get(context).initslidablecontroller(this);
    // HomePageCubit.get(context).getSessions();
    // var student =  StudentsCubit.get(context).studentsEntities?.data;
    // await StudentsCubit.get(context).getUserProfile(
    //     userId: 3,
    //     programId: studentsEntities?.data?[index].program?.id ?? 0);
    await StudentsCubit.get(context).getUserFeedBack(3);
    // await StudentsCubit.get(context).getUserSessions(
    //   programId: studentsEntities?.data?[index].program?.id ?? 0,
    //   userId: student?.id ?? 0,
    // );
    await StudentsCubit.get(context).getUserQuizzes(
      programId: 1,
      userId: 3,
    );
    await StudentsCubit.get(context)
        .getStudentAssignment(programId: 1, userId: 3);
  }

  @override
  void initState() {
    loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );
    fetchData();
    LectureCubit.get(context).initController(this);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = LectureCubit.get(context);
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
          LectureStats(
            horizontalPadding: 0,
            state: widget.isFinishedLecture!
                ? LectureStatesEnum.finished
                : LectureStatesEnum.dated,
          ),
          24.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const LectureData(),
              16.pw,
              LectureLink(
                isFinishedLecture: widget.isFinishedLecture,
              ),
            ],
          ),
          16.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CustomElevatedButton(
              text: widget.isFinishedLecture!
                  ? "كتابة التقرير"
                  : "التوجهة الي المحاضرة",
              onPressed: widget.isFinishedLecture!
                  ? () =>
                      Navigator.pushNamed(context, RoutePaths.lectureReportView)
                  // showModalSheet(
                  //       isFixedSize: true,
                  //       minHeight: 552.h,
                  //       context,
                  //       widget: const TeacherReportBottomSheetDesign(),
                  //     )
                  : () => Navigator.pushNamed(
                      context, RoutePaths.lectureDetailsView),
              elevatedButtonheight: 42.h,
              color: MainColors.blueTextColor,
              radius: 16.r,
            ),
          ),
          20.ph,
          const StudentsChangeItem(),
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
