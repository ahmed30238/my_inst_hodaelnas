import 'package:badges/badges.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/under_list_container_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:eazifly/presentation/view/account_data/widgets/profile_image_widget.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/lecture_details_container.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/row_text.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentDataScreen extends StatelessWidget {
  const StudentDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = StudentsCubit.get(context);
    // log(" this is null data ?${cubit.userProfileEntities!}");
    // log(" this is null data ?${cubit.userProfileEntities!}");
    // log(" this is null data ?${cubit.userProfileEntities!}");

    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) {
        var user = cubit.userProfileEntities?.data?.user;
        var program = cubit.userProfileEntities?.data?.program;
      

        return Scaffold(
          appBar: CustomAppBar(
            mainTitle:
                user != null ? "${user.firstName} ${user.lastName}" : "null",
            leadingText: "الطلاب",
            isCenterTitle: true,
            customAction: [
              InkWell(
                onTap: () => cubit.updateAppBar(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: SvgPicture.asset(
                    MyImages.verticalDots,
                    fit: BoxFit.scaleDown,
                  ),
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
                    ProfileImageWidget(
                      decorationImage: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(user?.image ?? "")),
                      isEditable: false,
                      onEditTap: () {},
                      borderColor: MainColors.transparentColor,
                      borderWidth: 0,
                    ),
                    const RowTexts(staticData: true),
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        if (state is GetMyStudentsErrorState) {
                          return Text("message: ${state.errorMessage}");
                        }
                        if (cubit.userProfileEntities != null) {
                          return RowTexts(
                            userProfileModel: cubit.userProfileEntities!.data!,
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 14,
                              color: MainColors.blackText,
                            ),
                            attendancePercent: true,
                          );
                        }
                        return const LinearProgressIndicator().center();
                      },
                    ),
                    //! details container
                    20.ph,
                    BlocBuilder<StudentsCubit, StudentsState>(
                      builder: (context, state) {
                        if (cubit.userProfileEntities != null) {
                          return InkWell(
                            onTap: cubit.changeNextLect,
                            child: LectureDetailsContainer(
                              model: cubit.userProfileEntities!,
                              isNextLect: cubit.isNextLect,
                            ),
                          );
                        } else {
                          return const CircularProgressIndicator.adaptive();
                        }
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
      },
    );
  }
}
