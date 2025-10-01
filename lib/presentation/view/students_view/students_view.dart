import 'dart:developer';

import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:eazifly/presentation/view/students_view/widgets/details_row_widget.dart';
import 'package:eazifly/presentation/view/students_view/widgets/details_row_widget_loader.dart';
import 'package:eazifly/presentation/view/students_view/widgets/title_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentsView extends StatefulWidget {
  const StudentsView({super.key});

  @override
  State<StudentsView> createState() => _StudentsViewState();
}

class _StudentsViewState extends State<StudentsView>
    with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    StudentsCubit.get(context).initslidablecontroller(this);
    StudentsCubit.get(context).getMyStudents(context);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!; // إضافة متغير lang
    var cubit = StudentsCubit.get(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      appBar: MainAppBar(
        rightNoification: false,
        leadingTitle: lang.students, // استخدام المتغير lang
        onDrawerTap: () => _scaffoldKey.currentState!.openDrawer(),
        customactions: [
          InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              RoutePaths.chatsViewPath,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: AppbarIconWidget(
                iconWidget: SvgPicture.asset(
                  MyImages.messages,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
          )
        ],
      ),
      body: BlocBuilder<StudentsCubit, StudentsState>(
        builder: (context, state) {
          // معالجة حالة الخطأ
          if (state is GetMyStudentsErrorState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64.w,
                    color: Colors.red,
                  ),
                  16.ph,
                  Text(
                    lang.dataLoadError, // استخدام المتغير lang
                    style: TextStyle(fontSize: 16.sp),
                  ),
                  8.ph,
                  Text(
                    state.errorMessage,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  24.ph,
                  ElevatedButton(
                    onPressed: () => cubit.getMyStudents(context),
                    child: Text(lang.retry), // استخدام المتغير lang
                  ),
                ],
              ),
            );
          }

          // معالجة حالة التحميل
          if (cubit.getStudentsLoader) {
            return const DetailsRowWidgetShimmer();
          }

          final students = cubit.studentsEntities?.data;

          // معالجة حالة عدم وجود بيانات
          if (students == null || students.isEmpty) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: NoDataAnimatedImageWidget(
                    message: lang.noRegisteredStudents, // استخدام المتغير lang
                  ),
                ),
              ],
            );
          }

          // عرض البيانات
          return Column(
            children: [
              15.ph,
              CustomTextFormField(
                controller: _searchController,
                hintText: lang.searchHint, // استخدام المتغير lang
                prefixIconWidget: const PrefixSearchFormField(),
                suffixIconWidget: const SuffixMenuFormField(),
                onChanged: (value) {
                  // إضافة وظيفة البحث هنا
                  // cubit.searchStudents(value);
                },
              ),
              24.ph,
              const TitleRowWidget(),
              Expanded(
                child: ListView.separated(
                  itemCount: students.length,
                  separatorBuilder: (context, index) =>
                  const SeparatedWidget(verticalPadding: 0),
                  itemBuilder: (context, index) {
                    final studentData = students[index];
                    final student = studentData.student;
                    final program = studentData.program;
                    final nextSession = program?.nextSession;

                    log("this is image ${student?.image}");

                    return DetailsRowWidget(
                      image: student?.image ?? "",
                      name:
                      "${student?.firstName ?? ''} ${student?.lastName ?? ''}",
                      age: "${student?.age} ${lang.year}", // استخدام المتغير lang
                      nextAppointment: nextSession != null
                          ? "${nextSession.year}-${nextSession.month.toString().padLeft(2, '0')}-${nextSession.day.toString().padLeft(2, '0')}"
                          : "—",
                      program: program?.title ?? "—",
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RoutePaths.studentDataScreenPath,
                          arguments: {
                            "cubit": cubit,
                            "programId": program?.id ?? 0,
                            "userId": student?.id ?? 0,
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}