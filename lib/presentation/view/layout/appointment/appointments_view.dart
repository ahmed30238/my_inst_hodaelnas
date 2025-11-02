import 'dart:developer';

import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_cubit.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_state.dart';
import 'package:eazifly/presentation/view/layout/appointment/widgets/arrow_forward_backward_item.dart';
import 'package:eazifly/presentation/view/layout/appointment/widgets/calender_item.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/routes/paths.dart';

class AppointmentView extends StatefulWidget {
  const AppointmentView({super.key});

  @override
  State<AppointmentView> createState() => _AppointmentViewState();
}

class _AppointmentViewState extends State<AppointmentView> {
  late final AppointmentsCubit cubit;

  @override
  void initState() {
    cubit = AppointmentsCubit.get(context);
    var date = DateTime.now();
    formatDateToYearMonthDay(date);

    cubit.getSessionsByDate(
      date: date.toString().substring(0, 11),
      isLoadMore: false,
    );
    cubit.sessionByDateScrollController.addListener(() {
      if (cubit.sessionByDateScrollController.position.pixels >=
          cubit.sessionByDateScrollController.position.maxScrollExtent * 0.9) {
        cubit.loadMoreSessions(date: date.toString().substring(0, 11));
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    return Scaffold(
      body: Column(
        children: [
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              16.ph,
              CustomTextFormField(
                hintText: lang.searchHint,
                prefixIconWidget: const PrefixSearchFormField(),
                suffixIconWidget: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17.w),
                  child: SvgPicture.asset(MyImages.menu),
                ),
              ),
              12.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ArrowsForwardAndBackward(
                    nextTap: () => cubit.incrementCalenderIndex(),
                    prevTap: () => cubit.decrementCalenderIndex(),
                  ),
                  GestureDetector(
                    onTap: () {
                      cubit.changCalenderIndex(0);
                      log(DateTime.now().toString().substring(0, 11));
                      cubit.getSessionsByDate(
                        date: DateTime.now().toString().substring(0, 11),
                      );
                    },
                    child: TextedContainer(
                      radius: 16.r,
                      width: 86.w,
                      height: 28.h,
                      text: lang.showToday,
                    ),
                  ),
                ],
              ),
              12.ph,
              SizedBox(
                height: 52.h,
                width: 340.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BlocBuilder<AppointmentsCubit, AppointmentsState>(
                      builder: (context, state) => SizedBox(
                        width: 340.w,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,

                          itemBuilder: (context, index) {
                            bool isSelected = cubit.index == index;
                            return InkWell(
                              onTap: () {
                                cubit.changCalenderIndex(index);
                                cubit.getSessionsByDate(
                                  date: cubit.next7Days[index]
                                      .toString()
                                      .substring(0, 11),
                                );
                              },
                              child: CalenderTimeTableItem(
                                index: index,
                                isSelected: isSelected,
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => 4.pw,
                          itemCount: 7,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              12.ph,
            ],
          ),
          BlocBuilder<AppointmentsCubit, AppointmentsState>(
            builder: (context, state) {
              if (state is GetSessionsLoadingState) {
                return const Expanded(child: LectureTimeTableShimmer());
              }

              if (state is GetSessionsErrorState) {
                return Expanded(
                  child: NoDataAnimatedImageWidget(
                    message: "${lang.errorOccurred}: ${state.error}",
                  ),
                );
              }

              final sessions = cubit.getMySessionsEntities?.data;
              return Expanded(
                child: sessions?.isNotEmpty == true
                    ? ListView.separated(
                        controller: cubit.sessionByDateScrollController,
                        itemBuilder: (context, index) {
                          if (index == sessions?.length) {
                            return LectureTimeTableLoaderContainer();
                          }
                          final session = sessions![index];

                          return LectureTimeTableContainer(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                RoutePaths.lectureView,
                                arguments: session.id ?? -1,
                              );
                            },
                            model: session,
                          );
                        },
                        separatorBuilder: (context, index) {
                          if (cubit.isLoadingMore &&
                              index == sessions!.length - 1) {
                            return const SizedBox.shrink();
                          }
                          return 8.ph;
                        },
                        itemCount:
                            (sessions?.length ?? 0) +
                            (cubit.isLoadingMore ? 1 : 0),
                      )
                    : NoDataAnimatedImageWidget(message: lang.noData),
              );
            },
          ),
        ],
      ),
    );
  }
}
