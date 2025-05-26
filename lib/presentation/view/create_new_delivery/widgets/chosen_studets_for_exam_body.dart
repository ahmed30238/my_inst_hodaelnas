import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/controller/create_new_delivery/createnewdelivery_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/checked_box_list_tile_item.dart';
import 'package:eazifly/presentation/view/improvement/widget/choose_teacher_program_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChosenStudentsForExamBody extends StatelessWidget {
  const ChosenStudentsForExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    CreatenewdeliveryCubit cubit = CreatenewdeliveryCubit.get(context);
    return ListView(
      children: [
        const CustomTextFormField(
          hintText: "أكتب للبحث",
          prefixIconWidget: PrefixSearchFormField(),
          suffixIconWidget: SuffixMenuFormField(),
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
              for (var i = 0; i < 7; i++) {
                cubit.checked.add(false);
              }
              return CheckedBoxListTileItem(
                age: "",
                name: "df",
                image: "",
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
            itemCount: 7,
          ),
        ),
      ],
    );
  }
}
