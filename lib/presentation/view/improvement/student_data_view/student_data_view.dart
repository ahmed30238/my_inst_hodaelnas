import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_cubit.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/nested_avatar_with_text.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/model/persona_model.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:eazifly/presentation/view/test_delivery/widget/student_stats.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentDataView extends StatefulWidget {
  const StudentDataView({super.key});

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
    var cubit = StudentDataCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "نايف الجزائري",
        leadingText: "البرامج",
        onLeadinTap: () => Navigator.pop(context),
        leadingIcon: Icons.arrow_back_ios,
      ),
      body: Column(
        children: [
          8.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SizedBox(
              height: 59.h,
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: PersonaListTile(
                  imageContainerHeight: 40.h,
                  imageContainerWidth: 56.w,
                  radius: 4.r,
                  trailingIcon: Icons.arrow_forward_ios,
                  trailingIconSize: 12.r,
                  model: model[1],
                ),
              ),
            ),
          ),
          16.ph,
          const StudentStats(),
          16.ph,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            height: 108.h,
            width: 343.w,
            decoration: BoxDecoration(
              color: MainColors.veryLightGrayFormField,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                12.ph,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "الطلاب المشتركين",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "عرض الكل",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: MainColors.blueTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
                12.ph,
                const NestedAvatarWithText(),
              ],
            ),
          ),
          16.ph,
          BlocBuilder<StudentDataCubit, StudentDataState>(
            builder: (context, state) {
              var cubit = StudentDataCubit.get(context);
              return CustomTabBar(
                tabs: List.generate(
                  cubit.tabs.length,
                  (index) => Text(
                    cubit.tabs[index],
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.grayTextColors,
                    ),
                  ),
                ),
                controller: cubit.controller,
              );
            },
          ),
          8.ph,
          Expanded(
            child: TabBarView(
              controller: cubit.controller,
              children: List.generate(
                cubit.tabs.length,
                (index) => cubit.screens[index],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
