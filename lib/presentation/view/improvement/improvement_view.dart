import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_state.dart';
import 'package:eazifly/presentation/view/improvement/widget/cat_type.dart';
import 'package:eazifly/presentation/view/improvement/widget/peer_support_view.dart';
import 'package:eazifly/presentation/view/improvement/widget/supervision_reports.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImprovementScreen extends StatefulWidget {
  const ImprovementScreen({super.key});

  @override
  State<ImprovementScreen> createState() => _ImprovementScreenState();
}

class _ImprovementScreenState extends State<ImprovementScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    ImprovementCubit.get(context).initController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: MainAppBar(
        rightNoification: false,
        isCentered: false,
        leadingTitle: "تحسين",
        onDrawerTap: () => Builder(
          builder: (context) {
            return InkWell(onTap: () => Scaffold.of(context).openDrawer());
          },
        ),
        customactions: const [],
      ),
      body: BlocBuilder<ImprovementCubit, ImprovementState>(
        builder: (context, state) {
          ImprovementCubit cubit = ImprovementCubit.get(context);
          return Column(
            children: [
              CustomTabBar(
                controller: cubit.controller,
                // index: cubit.controller.index,
                
                tabs: [
                  SizedBox(
                    width: 88.w,
                    child: Center(
                      child: Text(
                        "تقارير الإشراف",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 14,
                          color: cubit.controller.index == 0
                              ? MainColors.blueTextColor
                              : MainColors.blackText,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 79.w,
                    child: Center(
                      child: Text(
                        "دعم الزملاء",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 14,
                          color: cubit.controller.index == 1
                              ? MainColors.blueTextColor
                              : MainColors.blackText,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              cubit.controller.index == 0
                  ? Padding(
                      padding: EdgeInsets.only(
                        right: 16.w,
                        left: 16.w,
                        top: cubit.controller.index == 0 ? 16.h : 0,
                      ),
                      child: CustomTextFormField(
                        hintText: "أكتب للبحث",
                        prefixIconWidget: const PrefixSearchFormField(),
                        suffixIconWidget: InkWell(
                          onTap: () {
                            showModalSheet(
                              maxHeight: 300.h,
                              minHeight: 246.h,
                              context,
                              widget: Container(
                                color: MainColors.white,
                                child: Column(
                                  children: [
                                    24.ph,
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16.w,
                                      ),
                                      child: SizedBox(
                                        height: 42.h,
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 8.w,
                                            ),
                                            child: Text(
                                              'تصنيف حسب',
                                              textAlign: TextAlign.right,
                                              style:
                                                  MainTextStyle.boldTextStyle(
                                                color: MainColors.blackText,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    ...List.generate(
                                      3,
                                      (index) => InkWell(
                                        onTap: () =>
                                            cubit.changeCategoryIndex(index),
                                        child: BlocBuilder<ImprovementCubit,
                                            ImprovementState>(
                                          builder: (context, state) {
                                            return CategoryType(
                                              isSelected:
                                                  cubit.categoryIndex == index,
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          child: Padding(
                            padding: EdgeInsets.only(left: 12.w),
                            child: SvgPicture.asset(
                              MyImages.community,
                            ),
                          ),
                        ),
                      ),
                    )
                  : 0.ph,
              20.ph,
              Expanded(
                child: TabBarView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: cubit.controller,
                  children: List.generate(
                    2,
                    (index) {
                      return bodies[cubit.controller.index];
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

var bodies = [
  const SupervisionReportsView(),
  const PeerSupport(),
];
