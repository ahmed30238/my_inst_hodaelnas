import 'dart:developer';

import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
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
  @override
  void initState() {
    StudentsCubit.get(context).initslidablecontroller(this);
    StudentsCubit.get(context).getMyStudents();
    super.initState();
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    var cubit = StudentsCubit.get(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      appBar: MainAppBar(
        rightNoification: false,
        leadingTitle: "الطلاب",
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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<StudentsCubit, StudentsState>(
            builder: (context, state) {
              if (state is GetMyStudentsErrorState) {
                return Text("message: ${state.errorMessage}");
              }

              final students = cubit.studentsEntities?.data;
              if (cubit.getStudentsLoader) {
                return const DetailsRowWidgetShimmer();
              }

              if (students == null || students.isEmpty) {
                return const Center(
                  child: NoDataAnimatedImageWidget(
                      message: "ليس لديك طلاب مسجلين"),
                );
              }
              // if(st)

              return Column(
                children: [
                  15.ph,
                  const CustomTextFormField(
                    hintText: "أكتب للبحث",
                    prefixIconWidget: PrefixSearchFormField(),
                    suffixIconWidget: SuffixMenuFormField(),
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
                          age: "${student?.age} عام",
                          nextAppointment: nextSession != null
                              ? "${nextSession.year}-${nextSession.month}-${nextSession.day}"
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
          )
        ],
      ),
    );
  }
}
