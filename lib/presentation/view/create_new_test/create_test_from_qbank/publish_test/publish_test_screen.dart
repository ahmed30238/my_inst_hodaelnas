import 'package:eazifly/core/component/animated_loader.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/checked_box_list_tile_item.dart';
import 'package:eazifly/presentation/view/improvement/widget/choose_teacher_program_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PublishTest extends StatelessWidget {
  const PublishTest({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateNewTestCubit.get(context);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              24.ph,
              Align(
                alignment: Alignment.center,
                child: Text(
                  "برجاء إختيار الطلاب التابعين للإختبار",
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
              ),
              24.ph,
              const CustomTextFormField(
                hintText: "أكتب للبحث",
                prefixIconWidget: PrefixSearchFormField(),
              ),
              16.ph,
              BlocBuilder(
                bloc: cubit,
                builder: (context, state) => ChooseAllCheckBox(
                  onChanged: (p0) {
                    cubit.changeAllCheckedValue();
                    cubit.checked = List.generate(
                      cubit.checked.length,
                      (index) => cubit.isAllChecked,
                    );
                  },
                  value: cubit.isAllChecked,
                ),
              ),
              8.ph,
              BlocBuilder(
                bloc: cubit,
                builder: (context, state) => ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    for (var i = 0; i < 8; i++) {
                      cubit.checked.add(false);
                    }
                    return CheckedBoxListTileItem(
                      areaHeight: 59.h,
                      vPadding: 0,
                      hPadding: 8.pw,
                      subTitle: const Text("16 عام"),
                      imageheight: 40.h,
                      imageWidth: 40.w,
                      radius: 16.r,
                      onChanged: (p0) {
                        cubit.changeCheckBoxVal(index);
                      },
                      value: cubit.checked[index],
                    );
                  },
                  // separatorBuilder: (context, index) => 10.ph,
                  itemCount: 8,
                ),
              ),
            ],
          ),
        ),
        8.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomElevatedButton(
            elevatedButtonheight: 48.h,
            text: "نشر",
            onPressed: () {
              showAdaptiveDialog(
                context: context,
                builder: (context) => Dialog(
                  insetPadding: EdgeInsets.zero,
                  child: Container(
                    height: 220.h,
                    width: 298.w,
                    decoration: BoxDecoration(
                        color: MainColors.white,
                        borderRadius: BorderRadius.circular(20.r)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "جاري مراجعة الأسئلة قبل النشر",
                            style: MainTextStyle.boldTextStyle(fontSize: 16),
                          ),
                          Text(
                            "يُرجى الانتظار حتى يتم التحقق من صحة جميع الأسئلة قبل نشر الاختبار.",
                            textAlign: TextAlign.center,
                            style: MainTextStyle.mediumTextStyle(
                              fontSize: 12,
                              color: MainColors.grayTextColors,
                            ),
                          ),
                          const AnimatedLoader(),
                        ],
                      ),
                    ),
                  ),
                ),
                barrierDismissible: true,
              );
            },
            radius: 16.r,
            color: MainColors.blueTextColor,
          ),
        ),
        32.ph
      ],
    );
  }
}
