import 'dart:developer';

import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/under_list_container_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:eazifly/presentation/view/students_view/student_data/student_profile_image.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/row_text.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/row_text_loader.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentDataScreen extends StatefulWidget {
  final int index;
  const StudentDataScreen({super.key, required this.index});

  @override
  State<StudentDataScreen> createState() => _StudentDataScreenState();
}

class _StudentDataScreenState extends State<StudentDataScreen>
    with SingleTickerProviderStateMixin {
  late StudentsCubit cubit;

  @override
  void initState() {
    cubit = StudentsCubit.get(context);
    cubit.initController(this);
    cubit.fetchData(index: widget.index);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var user = cubit.userProfileEntities?.data?.user;
    log("my id ${user?.id ?? 0}");

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight.h),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomAppBar(
            mainTitle: user != null ? "${user.firstName} ${user.lastName}" : "",
            leadingText: "الطلاب",
            isCenterTitle: true,
            customAction: [
              InkWell(
                onTap: () {},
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
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                24.ph,
                //! student profile image
                AvatarImage(
                  width: 100.w,
                  height: 100.h,
                  imageUrl: user?.image ?? "",
                  shape: BoxShape.circle,
                ),
                const RowTexts(staticData: true),
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) {
                    log(user?.image ?? "no img");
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
                    return const RowTextLoader();
                  },
                ),
                //! details container
                20.ph,
                // BlocBuilder<StudentsCubit, StudentsState>(
                //   builder: (context, state) {
                //     if (cubit.userProfileEntities != null) {
                //       return InkWell(
                //         onTap: cubit.changeNextLect,
                //         child: LectureDetailsContainer(
                //           model: cubit.userProfileEntities!,
                //           index: 0,
                //           isNextLect: cubit.isNextLect,
                //         ),
                //       );
                //     } else {
                //       return const CircularProgressIndicator.adaptive();
                //     }
                //   },
                // ),

                //! custom tabbar
                16.ph,
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) {
                    return CustomTabBar(
                      controller: cubit.controller!,
                      tabs: List.generate(
                        cubit.tabs.length,
                        (index) {
                          bool isSelected = cubit.controller?.index == index;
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
                //! tabrbar body screens
                8.ph,
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) =>
                      cubit.screens(context)[cubit.controller!.index],
                ),
              ],
            ),
          ),
          UnderListContainer(
            userId: user?.id ?? 0,
          ),
        ],
      ),
    );
  }
}
