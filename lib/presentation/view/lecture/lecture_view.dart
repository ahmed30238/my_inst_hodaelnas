import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_data_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_link_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecure_tabbar.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureView extends StatefulWidget {
  const LectureView({super.key});

  @override
  State<LectureView> createState() => _LectureViewState();
}

class _LectureViewState extends State<LectureView>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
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
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          10.ph,
          const LectureStats(),
          24.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const LectureData(),
              16.pw,
              const LectureLink(),
            ],
          ),
          16.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CustomElevatedButton(
              text: "التوجهة الي المحاضرة",
              onPressed: () {},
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
              return cubit.screens[cubit.controller.index];
            },
          ),
          8.ph,
        ],
      ),
    );
  }
}
