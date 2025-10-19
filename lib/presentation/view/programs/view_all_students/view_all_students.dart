import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_cubit.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/enums/search_by_enum.dart';
import '../../../../core/search_system/searchable_interface.dart';
import '../../../controller/create_new_test/create_new_test_cubit.dart';

class ViewAllStudents extends StatefulWidget {
  final int programId;

  const ViewAllStudents({super.key, required this.programId});

  @override
  State<ViewAllStudents> createState() => _ViewAllStudentsState();
}

class _ViewAllStudentsState extends State<ViewAllStudents> {
  late ProgramDetailsCubit cubit;
  late CreateNewTestCubit createNewTestCubit;

  @override
  void initState() {
    createNewTestCubit = context.read<CreateNewTestCubit>();
    cubit = ProgramDetailsCubit.get(context);
    createNewTestCubit.updateProgramId(
      cubit.getProgramDetailsEntities?.data?.id ?? 0,
    );
    createNewTestCubit.initStudentsScrollController();
    createNewTestCubit.getProgramUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight.h),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomAppBar(
            leadingCustomWidth: 80.w,
            mainTitle: cubit.getProgramDetailsEntities?.data?.title ?? "",
            leadingText: lang.back,
            isCenterTitle: true,
            onLeadinTap: () => back(context),
          ),
        ),
      ),
      body: BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
        builder: (context, state) {
          var studentList = createNewTestCubit.getProgramUsersEntities?.data;

          return ListView(
            controller: createNewTestCubit.studentScrollController,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              16.ph,
              CustomTextFormField(
                controller: createNewTestCubit.searchController,
                hintText:
                    createNewTestCubit.studentSearchType ==
                        SearchByEnum.name.requestValue
                    ? lang.searchHint
                    : 'ابحث برقم التليفون',
                prefixIconWidget: const PrefixSearchFormField(),
                suffixIconWidget: SuffixMenuFormField(
                  onTap: () {
                    context.showSearchMenu<CreateNewTestCubit>(
                      config: SearchConfig(
                        availableTypes: [SearchByEnum.name, SearchByEnum.phone],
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
              ),
              20.ph,
              if (createNewTestCubit.getProgramUsersLoader &&
                  studentList == null)
                const Center(child: CircularProgressIndicator()),

              if (studentList != null && studentList.isEmpty)
                Center(child: Text(lang.noStudentsCurrently)),

              if (studentList != null && studentList.isNotEmpty)
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var student = studentList[index];
                    return PersonaListTile(
                      onTap: () {
                        log("${student.id} ${createNewTestCubit.programId}");
                        Navigator.pushNamed(
                          context,
                          RoutePaths.studentDataScreenPath,
                          arguments: {
                            "programId": createNewTestCubit.programId,
                            "userId": student.id,
                          },
                        );
                      },
                      image: student.image ?? "",
                      subTitle: Text(
                        "${student.age} عام",
                        style: MainTextStyle.mediumTextStyle(fontSize: 12),
                      ),
                      radius: 16.r,
                      title: "${student.firstName} ${student.lastName}",
                    );
                  },
                  separatorBuilder: (context, index) => 8.ph,
                  itemCount: studentList.length,
                ),

              if (createNewTestCubit.isLoadingMoreProgramStudents)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Center(child: CircularProgressIndicator.adaptive()),
                ),
            ],
          );
        },
      ),
    );
  }
}
