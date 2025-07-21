import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/checked_box_list_tile_item.dart';
import 'package:eazifly/presentation/view/improvement/widget/choose_teacher_program_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseStudensBody extends StatefulWidget {
  const ChooseStudensBody({super.key});

  @override
  State<ChooseStudensBody> createState() => _ChooseStudensBodyState();
}

class _ChooseStudensBodyState extends State<ChooseStudensBody> {
  late CreateTestFromBeginningCubit cubit;
  @override
  void initState() {
    cubit = CreateTestFromBeginningCubit.get(context);
    cubit.getProgramUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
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
              BlocBuilder<CreateTestFromBeginningCubit,
                  CreatetestfrombeginningState>(
                builder: (context, state) {
                  var studentList = cubit.getProgramUsersEntities?.data;

                  if (state is GetProgramUsersLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (studentList == null || studentList.isEmpty) {
                    return const Center(child: Text("لا يوجد طلاب حالياً"));
                  }

                  // تأكد أن طول checked يساوي عدد الطلاب مرة واحدة فقط
                  if (cubit.checked.length != studentList.length) {
                    cubit.checked =
                        List.generate(studentList.length, (_) => false);
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: studentList.length,
                    itemBuilder: (context, index) {
                      var student = studentList[index];
                      return CheckedBoxListTileItem(
                        age: student.age ?? "",
                        name: "${student.firstName} ${student.lastName}",
                        image: student.image ?? "",
                        areaHeight: 59.h,
                        vPadding: 0,
                        hPadding: 8.pw,
                        subTitle: Text(student.age ?? ""),
                        imageheight: 40.h,
                        imageWidth: 40.w,
                        radius: 16.r,
                        onChanged: (p0) {
                          cubit.changeCheckBoxVal(index);
                          cubit.selectUser(student.id ?? -1);
                        },
                        value: cubit.checked[index],
                      );
                    },
                  );
                },
              )
            ],
          ),
        ),
        8.ph,
        // Padding(
        //   padding: EdgeInsets.symmetric(horizontal: 16.w),
        //   child: CustomElevatedButton(
        //     height: 48.h,
        //     text: "نشر",
        //     onPressed: () {
        
        //     },
        //     radius: 16.r,
        //     color: MainColors.blueTextColor,
        //   ),
        // ),
        32.ph
      ],
    );
  }
}
