import 'dart:convert';

import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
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
import 'package:get_storage/get_storage.dart';
import 'package:lottie/lottie.dart';

LoginDataModel? loginData;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    loginData = LoginDataModel.fromJson(
      jsonDecode(GetStorage().read(StorageEnum.loginModel.name)),
    );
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
                arguments: 1,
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
                      // Check for loading state first
                      if (state is GetSessionsLoadingState) {
                        return const LectureTimeTableShimmer();
                      }

                      // Handle success state
                      if (state is GetSessionsSuccessState) {
                        if (state.getMySessionsEntities?.data?.isEmpty ??
                            true) {
                          return Lottie.asset(CustomAnimation.noData);
                        } else {
                          return ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) => Column(
                              children: [
                                LectureTimeTableContainer(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      RoutePaths.lectureView,
                                      arguments: state.getMySessionsEntities
                                              ?.data?[index].id ??
                                          -1,
                                    );
                                  },
                                  itemCount: index,
                                  model: state.getMySessionsEntities!,
                                ),
                                if (state.getMySessionsEntities?.data != null &&
                                    index ==
                                        state.getMySessionsEntities!.data!
                                                .length -
                                            1)
                                  10.ph,
                              ],
                            ),
                            separatorBuilder: (context, index) => 10.ph,
                            itemCount:
                                state.getMySessionsEntities?.data?.length ?? 0,
                          );
                        }
                      }

                      // Handle error state
                      if (state is GetSessionsErrorState) {
                        return Center(
                          child: Text(state.errorMessage),
                        );
                      }

                      // Initial state or fallback
                      return const SizedBox();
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
