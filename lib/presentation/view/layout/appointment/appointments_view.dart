import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_cubit.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_state.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/view/layout/appointment/widgets/arrow_forward_backward_item.dart';
import 'package:eazifly/presentation/view/layout/appointment/widgets/calender_item.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AppointmentView extends StatelessWidget {
  const AppointmentView({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = AppointmentsCubit.get(context);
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
                hintText: "أكتب للبحث",
                prefixIconWidget: const PrefixSearchFormField(),
                suffixIconWidget: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17.w),
                  child: SvgPicture.asset(
                    MyImages.menu,
                  ),
                ),
              ),
              12.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const ArrowsForwardAndBackward(),
                  TextedContainer(
                    radius: 16.r,
                    width: 86.w,
                    height: 28.h,
                    text: "عرض اليوم",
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
                    BlocBuilder<AppointmentsCubit, AppintmentsState>(
                      builder: (context, state) => SizedBox(
                        width: 340.w,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            bool isSelected = cubit.index == index;
                            return InkWell(
                              onTap: () => cubit.changCalenderIndex(index),
                              child: CalenderTimeTableItem(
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
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => LectureTimeTableContainer(
                index: index,
                model: HomePageCubit.get(context).model,
              ),
              separatorBuilder: (context, index) => 8.ph,
              itemCount: HomePageCubit.get(context).model?.data?.length ?? 0,
            ),
          ),
        ],
      ),
    );
  }
}
