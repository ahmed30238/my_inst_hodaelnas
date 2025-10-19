import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/checked_box_list_tile_item.dart';
import 'package:eazifly/presentation/view/improvement/widget/choose_teacher_program_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PublishTest extends StatefulWidget {

  const PublishTest({super.key});

  @override
  State<PublishTest> createState() => _PublishTestState();
}

class _PublishTestState extends State<PublishTest> {
  late CreateNewTestCubit cubit;

  @override
  void initState() {
    cubit = CreateNewTestCubit.get(context);
    cubit.getProgramUsers();
    super.initState();
  }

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
                builder: (context, state) =>
                    ChooseAllCheckBox(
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
              BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
                builder: (context, state) {
                  var studentList = cubit.getProgramUsersEntities?.data;

                  if (state is GetProgramUsersLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (studentList == null || studentList.isEmpty) {
                    return const Center(child: Text("لا يوجد طلاب حالياً"));
                  }

                  if (cubit.checked.length != studentList.length) {
                    cubit.checked = List.generate(
                      studentList.length,
                          (_) => false,
                    );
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
              ),
            ],
          ),
        ),
        8.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomElevatedButton(
            height: 48.h,
            text: "نشر",
            onPressed: () {
              if (cubit.selectedUsersIds.isNotEmpty) {
                cubit.assignUsersToQuiz(
                  context: context,
                  quizId: cubit.postQuizEntities?.id ?? -1,
                );
              } else {
                delightfulToast(
                  message: "يرجي اختيار احد الطلاب",
                  context: context,
                );
              }
            },
            radius: 16.r,
            color: MainColors.primary,
          ),
        ),
        32.ph,
      ],
    );
  }
}
