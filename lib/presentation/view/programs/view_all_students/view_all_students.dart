import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_cubit.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ViewAllStudents extends StatefulWidget {
  final int programId;
  const ViewAllStudents({super.key, required this.programId});

  @override
  State<ViewAllStudents> createState() => _ViewAllStudentsState();
}

class _ViewAllStudentsState extends State<ViewAllStudents> {
  late ProgramDetailsCubit cubit;
  @override
  void initState() {
    cubit = ProgramDetailsCubit.get(context);
    cubit.getProgramUsers(programId: widget.programId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!; // إضافة متغير lang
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
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          16.ph,
          CustomTextFormField(
            prefixIconWidget: const PrefixSearchFormField(),
            controller: TextEditingController(),
            suffixIconWidget: const SuffixMenuFormField(),
            hintText: lang.searchHint,
          ),
          20.ph,
          BlocBuilder<ProgramDetailsCubit, ProgramDetailsState>(
            builder: (context, state) {
              var studentList = cubit.getProgramUsersEntities?.data;

              if (state is GetProgramUsersLoadingState) {
                // عرض مؤشر تحميل أثناء انتظار البيانات
                return const Center(child: CircularProgressIndicator());
              }

              // إذا لا توجد بيانات
              if (studentList == null || studentList.isEmpty) {
                return Center(child: Text(lang.noStudentsCurrently));
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  var student = studentList[index];
                  return StudentItem(
                    age: "${student.age} ${lang.year}",
                    image: "${student.image}",
                    name: "${student.firstName} ${student.lastName}",
                    nextDate: "",
                  );
                },
                separatorBuilder: (context, index) => 8.ph,
                itemCount: studentList.length,
              );
            },
          ),
        ],
      ),
    );
  }
}

class StudentItem extends StatelessWidget {
  final String name;
  final String image;
  final String age;
  final String nextDate;
  const StudentItem({
    super.key,
    required this.name,
    required this.image,
    required this.age,
    required this.nextDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 77.h,
      width: 343.w,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: MainColors.inputFill,
        borderRadius: 16.cr,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AvatarWidget(
            image: image,
          ),
          8.pw,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                ),
              ),
              8.ph,
              Text(
                age,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                  color: MainColors.onSurfaceSecondary,
                ),
              ),
            ],
          ),
          // const Spacer(),
          // Column(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   crossAxisAlignment: CrossAxisAlignment.center,
          //   children: [
          //     Text(
          //       lang.nextLecture,
          //       style: MainTextStyle.boldTextStyle(
          //         fontSize: 12,
          //         color: MainColors.grayTextColors,
          //       ),
          //     ),
          //     8.ph,
          //     Text(
          //       nextDate,
          //       style: MainTextStyle.boldTextStyle(
          //         fontSize: 14,
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}

class AvatarWidget extends StatelessWidget {
  final String image;
  const AvatarWidget({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return AvatarImage(
      height: 40.h,
      imageUrl: image,
      width: 40.w,
      shape: BoxShape.circle,
    );
  }
}// todo