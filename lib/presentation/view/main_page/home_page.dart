import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:eazifly/presentation/view/main_page/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    HomePageCubit.get(context).getSessions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = HomePageCubit.get(context);
    // var sessios = HomePageCubit.get(context).getMySessionsEntities;
    return Column(
      children: [
        16.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const CustomTextFormField(
            hintText: "أكتب للبحث",
            prefixIconWidget: PrefixSearchFormField(),
          ),
        ),
        16.ph,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            4,
            (index) => InkWell(
              onTap: () => Navigator.pushNamed(
                arguments: false,
                context,
                index == 0
                    ? RoutePaths.lectureView
                    : index == 1
                        ? RoutePaths.studentPath
                        : index == 2
                            ? RoutePaths.programsViewPath
                            : RoutePaths.statisticsPath,
              ),
              child: Column(
                children: [
                  IconsContainer(
                    width: 48.w,
                    height: 48.h,
                    iconWidget: SvgPicture.asset(
                      iconsList[index],
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  8.ph,
                  Text(
                    textList[index],
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        36.ph,
        Expanded(
          child: BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              return ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "جدول المحاضرات",
                          style: MainTextStyle.boldTextStyle(fontSize: 14),
                        ),
                        Text(
                          "عرض الكل",
                          style: MainTextStyle.boldTextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  12.ph,
                  BlocBuilder<HomePageCubit, HomePageState>(
                    builder: (context, state) {
                      return cubit.model != null
                          ? cubit.model!.data!.isEmpty
                              ? Lottie.asset(CustomAnimation.noData)
                              : ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) => Column(
                                    children: [
                                      LectureTimeTableContainer(         
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            arguments: cubit.model?.data?[index]
                                                    .status ==
                                                "finished",
                                            RoutePaths.lectureView,
                                          );
                                        },
                                        index: index,
                                        model: cubit.model!,
                                      ),
                                      index == cubit.model?.data?.length
                                          ? 10.ph
                                          : 0.ph,
                                    ],
                                  ),
                                  separatorBuilder: (context, index) => 10.ph,
                                  itemCount: cubit.model?.data?.length ?? 2,
                                )
                          : const LectureTimeTableShimmer();
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
