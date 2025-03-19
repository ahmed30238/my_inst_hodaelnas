import 'package:badges/badges.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/under_list_container_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:eazifly/presentation/view/account_data/widgets/profile_image_widget.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/lecture_details_container.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/row_text.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentDataScreen extends StatefulWidget {
  const StudentDataScreen({super.key});

  @override
  State<StudentDataScreen> createState() => _StudentDataScreenState();
}

class _StudentDataScreenState extends State<StudentDataScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    StudentsCubit.get(context).initController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = StudentsCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "محمود عمر",
        leadingText: "الطلاب",
        isCenterTitle: true,
        customAction: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SvgPicture.asset(
              MyImages.verticalDots,
              fit: BoxFit.scaleDown,
            ),
          ),
        ],
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                24.ph,
                const ProfileImageWidget(
                  image: MyImages.persona,
                  isEditable: false,
                  borderColor: MainColors.transparentColor,
                  borderWidth: 0,
                ),
                RowTexts(
                  model: titles,
                ),
                RowTexts(
                  model: studentDataModel,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.blackText,
                  ),
                  attendancePercent: true,
                ),
                //! details container
                20.ph,
                BlocBuilder<StudentsCubit, StudentsState>(
                  builder: (context, state) {
                    return InkWell(
                      onTap: cubit.changeNextLect,
                      child: LectureDetailsContainer(
                        isNextLect: cubit.isNextLect,
                      ),
                    );
                  },
                ),

                //! custom tabbar
                16.ph,
                BlocBuilder<StudentsCubit, StudentsState>(
                  builder: (context, state) {
                    return CustomTabBar(
                      controller: cubit.controller,
                      tabs: List.generate(
                        cubit.tabs.length,
                        (index) {
                          bool isSelected = cubit.controller.index == index;
                          return index == 5
                              ? Badge(
                                showBadge: true,
                                  position: BadgePosition.topEnd(
                                    top: -10.h,
                                    end: -2.w,
                                  ),
                                  child: Text(
                                    cubit.tabs[index],
                                    style: MainTextStyle.boldTextStyle(
                                      fontSize: 12,
                                      color: isSelected
                                          ? MainColors.blueTextColor
                                          : MainColors.grayTextColors,
                                    ),
                                  ),
                                )
                              : Text(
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
                //! tabrbar body screens
                8.ph,
                BlocBuilder<StudentsCubit, StudentsState>(
                  bloc: cubit,
                  builder: (context, state) {
                    return cubit.screens[cubit.controller.index];
                  },
                ),
              ],
            ),
          ),
          const UnderListContainer(),
        ],
      ),
    );
  }
}
