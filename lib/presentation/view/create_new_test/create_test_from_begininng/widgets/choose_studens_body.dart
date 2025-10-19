import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/search_system/searchable_interface.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/checked_box_list_tile_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/component/suffix_menu_form_field.dart';
import '../../../../../core/enums/search_by_enum.dart';
import '../../../../controller/create_new_test/create_new_test_cubit.dart';
import '../../../../controller/create_new_test/create_new_test_state.dart';
import '../../../improvement/widget/choose_teacher_program_bottom_sheet.dart';

class ChooseStudentsBody extends StatefulWidget {
  const ChooseStudentsBody({super.key});

  @override
  State<ChooseStudentsBody> createState() => _ChooseStudentsBodyState();
}

class _ChooseStudentsBodyState extends State<ChooseStudentsBody> {
  late CreateTestFromBeginningCubit cubit;
  late CreateNewTestCubit createNewTestCubit;

  @override
  void initState() {
    createNewTestCubit = context.read<CreateNewTestCubit>();
    cubit = CreateTestFromBeginningCubit.get(context);
    createNewTestCubit.initStudentsScrollController();
    createNewTestCubit.getProgramUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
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
              BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
                builder: (context, state) {
                  var lang = context.loc!;
                  return CustomTextFormField(
                    controller: createNewTestCubit.searchController,
                    hintText:
                        createNewTestCubit.studentSearchType ==
                            SearchByEnum.name.requestValue
                        ? lang.searchHint
                        : 'ابحث برقم التليفون',
                    prefixIconWidget: const PrefixSearchFormField(),
                    suffixIconWidget: SuffixMenuFormField(
                      onTap: () {
                        // مع custom configuration
                        context.showSearchMenu<CreateNewTestCubit>(
                          config: SearchConfig(
                            availableTypes: [
                              SearchByEnum.name,
                              SearchByEnum.phone,
                            ],
                            title: 'اختر طريقة البحث',
                            primaryColor: Colors.green,
                          ),
                        );
                      },
                    ),
                    onChanged: (value) {
                      if (value.length >= 3) {
                        if (createNewTestCubit.studentSearchType ==
                            SearchByEnum.name.requestValue) {
                          createNewTestCubit.getProgramUsers(name: value);
                        } else {
                          createNewTestCubit.getProgramUsers(phone: value);
                        }
                      } else if (value.isEmpty) {
                        createNewTestCubit.getProgramUsers();
                      }
                    },
                  );
                },
              ),
              16.ph,
              BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
                builder: (context, state) => ChooseAllCheckBox(
                  onChanged: (p0) {
                    cubit.changeAllCheckedValue();
                    var studentList =
                        createNewTestCubit.getProgramUsersEntities?.data;
                    if (studentList != null) {
                      cubit.checked = List.generate(
                        studentList.length,
                        (index) => cubit.isAllChecked,
                      );
                    }
                  },
                  value: cubit.isAllChecked,
                ),
              ),
              8.ph,
            ],
          ),
        ),

        Expanded(
          child: BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
            builder: (context, state) {
              var studentList =
                  createNewTestCubit.getProgramUsersEntities?.data;

              if (state is GetProgramUsersLoadingState) {
                return const Center(child: CircularProgressIndicator());
              }

              if (studentList == null || studentList.isEmpty) {
                return const Center(child: Text("لا يوجد طلاب حالياً"));
              }

              if (createNewTestCubit.checked.length < studentList.length) {
                createNewTestCubit.checked.addAll(
                  List.generate(
                    studentList.length - createNewTestCubit.checked.length,
                    (_) => false,
                  ),
                );
              } else if (createNewTestCubit.checked.length >
                  studentList.length) {
                createNewTestCubit.checked = List.generate(
                  studentList.length,
                  (_) => false,
                );
              }

              return ListView.builder(
                controller: createNewTestCubit.studentScrollController,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: studentList.length + 1, // +1 for loading indicator
                itemBuilder: (context, index) {
                  // Loading indicator at the end
                  if (index == studentList.length) {
                    if (state is GetProgramUsersLoadingMoreState) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    }
                    return const SizedBox.shrink();
                  }

                  var student = studentList[index];
                  return CheckedBoxListTileItem(
                    age: "${student.age} عام",
                    name: "${student.firstName} ${student.lastName}",
                    image: student.image ?? "",
                    areaHeight: 59.h,
                    vPadding: 0,
                    hPadding: 8.pw,
                    subTitle: Text(
                      "${student.age} عام",
                      style: MainTextStyle.mediumTextStyle(fontSize: 12),
                    ),
                    imageheight: 40.h,
                    imageWidth: 40.w,
                    radius: 16.r,
                    onChanged: (p0) {
                      createNewTestCubit.changeCheckBoxVal(index);
                      createNewTestCubit.selectUser(student.id ?? -1);
                    },
                    value: createNewTestCubit.checked[index],
                  );
                },
              );
            },
          ),
        ),
        32.ph,
      ],
    );
  }
}
