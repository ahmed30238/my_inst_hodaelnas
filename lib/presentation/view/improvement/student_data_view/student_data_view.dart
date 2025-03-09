import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_cubit.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:eazifly/presentation/view/account_data/account_data_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/participating_student_container.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_bottom_sheet.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_data_modal_sheet.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/model/persona_model.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_stats.dart';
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
        isCenterTitle: true,
        onLeadinTap: () => Navigator.pop(context),
        leadingIcon: Icons.arrow_back_ios,
        onTitleTapped: () => studentDataTitleBottomSheet(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                8.ph,
                InkWell(
                  onTap: () {
                    studentBottomSheet(context, cubit);
                  },
                  child: SizedBox(
                    height: 59.h,
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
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
                const ParticpatingStudentContainer(),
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
                SizedBox(
                  height: 400.h,
                  child: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    controller: cubit.controller,
                    children: List.generate(
                      cubit.tabs.length,
                      (index) => cubit.screens[index],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 16.h, bottom: 32.h),
            child: CustomElevatedButton(
              elevatedButtonWidth: 121.w,
              elevatedButtonheight: 37.h,
              radius: 32.r,
              text: "تقديم شكوي",
              onPressed: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                  isDismissible: true,
                  useSafeArea: true,
                  constraints:
                      BoxConstraints(minHeight: 552.h, maxHeight: 552.h),
                  context: context,
                  builder: (context) => CustomBottomSheetDesign(
                    radius: 8.r,
                    height: 552.h,
                    widget: ListView(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                      children: [
                        8.ph,
                        SizedBox(
                          height: 45.h,
                          width: 343.w,
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: Text(
                              "تقرير المعلم عن المحاضرة",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 15,
                                color: MainColors.blackText,
                              ),
                            ),
                          ),
                        ),
                        ...List.generate(
                          3,
                          (index) => Padding(
                            padding: EdgeInsets.only(bottom: 32.h),
                            child: TitledFormFieldItem(
                              titleText: "سؤال1",
                              formfieldHintText: "مثال1",
                              iconWidget: 0.ph,
                              maxLines: index == 2 ? 4 : 1,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 24.h),
                          child: CustomElevatedButton(
                            elevatedButtonWidth: 311.w,
                            elevatedButtonheight: 48.h,
                            color: MainColors.blueTextColor,
                            textSize: 16,
                            radius: 16.r,
                            text: "إرسال",
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              textSize: 14,
              color: MainColors.blueTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
