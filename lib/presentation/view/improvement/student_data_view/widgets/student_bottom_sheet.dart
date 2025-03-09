 import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_cubit.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/checked_box_list_tile_item.dart';
import 'package:eazifly/presentation/view/improvement/widget/choose_teacher_program_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 
  Future<dynamic> studentBottomSheet(BuildContext context, StudentDataCubit cubit) {
    return showModalSheet(
                    context,
                    maxHeight: 524.h,
                    isFixedSize: true,
                    minHeight: 524.h,
                    isDismissed: true,
                    widget: BlocProvider.value(
                      value: cubit,
                      child: Container(
                        decoration: BoxDecoration(
                          color: MainColors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16.r),
                            topRight: Radius.circular(16.r),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Column(
                            children: [
                              24.ph,
                              BlocBuilder<StudentDataCubit, StudentDataState>(
                                builder: (context, state) {
                                  var cubit = StudentDataCubit.get(context);
                                  return SizedBox(
                                    height: 52.h,
                                    child: ChooseAllCheckBox(
                                      onChanged: (p0) {
                                        cubit.changeAllCheckedValue();
                                        cubit.checked = List.generate(
                                          cubit.checked.length,
                                          (index) => cubit.isAllChecked,
                                        );
                                      },
                                      value: cubit.isAllChecked,
                                    ),
                                  );
                                },
                              ),
                              BlocBuilder<StudentDataCubit, StudentDataState>(
                                builder: (context, state) {
                                  var cubit = StudentDataCubit.get(context);
                                  return Expanded(
                                    child: ListView.separated(
                                      itemBuilder: (context, index) {
                                        for (var i = 0; i < 5; i++) {
                                          // replace with list length
                                          cubit.checked.add(false);
                                        }
                                        return SizedBox(
                                          height: 72.h,
                                          child: CheckedBoxListTileItem(
                                            onChanged: (p0) {
                                              cubit.changeCheckBoxVal(index);
                                            },
                                            value: cubit.checked[index],
                                          ),
                                        );
                                      },
                                      itemCount:
                                          5, // replace with list length
                                      separatorBuilder: (context, index) =>
                                          0.ph,
                                    ),
                                  );
                                },
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 24.h,
                                ),
                                child: CustomElevatedButton(
                                  text: "عرض",
                                  onPressed: () {},
                                  color: MainColors.blueTextColor,
                                  elevatedButtonWidth: double.infinity,
                                  elevatedButtonheight: 48.h,
                                  radius: 16.r,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
  }