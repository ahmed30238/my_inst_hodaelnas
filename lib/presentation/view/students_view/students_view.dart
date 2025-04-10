import 'dart:developer';

import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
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
    StudentsCubit.get(context).initController(this);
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
        children: [
          const CustomTextFormField(
            hintText: "أكتب للبحث",
            prefixIconWidget: PrefixSearchFormField(),
            suffixIconWidget: SuffixMenuFormField(),
          ),
          24.ph,
          const TitleRowWidget(),
          15.ph,
          BlocBuilder<StudentsCubit, StudentsState>(
            builder: (context, state) {
              if (state is GetMyStudentsErrorState) {
                return Text("message: ${state.errorMessage}");
              }
              if (cubit.studentsEntities?.data?.isNotEmpty ?? false) {
                return Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      var student =
                          cubit.studentsEntities?.data?[index].student;
                      log("this is image ${student?.image}");
                      return DetailsRowWidget(
                        image: student?.image ??
                            "https://hossam.mallahsoft.com/storage/client/instructor/1742280038.png",
                        name: "${student?.firstName} ${student?.lastName}",
                        age: "${student?.age}",
                        nextAppointment:
                            "${cubit.studentsEntities?.data?[index].program?.nextSession?.year}-${cubit.studentsEntities?.data?[index].program?.nextSession?.month}-${cubit.studentsEntities?.data?[index].program?.nextSession?.day}",
                        program:
                            "${cubit.studentsEntities?.data?[index].program?.title}",
                        onTap: () {
                          cubit.getUserProfile(
                              userId: student?.id ?? 0,
                              programId: cubit.studentsEntities?.data?[index]
                                      .program?.id ??
                                  0);
                          StudentsCubit.get(context).getUserFeedBack(
                            student?.id ?? 0,
                          );
                          StudentsCubit.get(context).getUserSessions(
                            programId: cubit.studentsEntities?.data?[index]
                                    .program?.id ??
                                0,
                            userId: student?.id ?? 0,
                          );
                          Navigator.pushNamed(
                            arguments: cubit,
                            context,
                            RoutePaths.studentDataScreenPath,
                          );
                        },
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SeparatedWidget(verticalPadding: 0),
                    itemCount: cubit.studentsEntities?.data?.length ?? 1,
                  ),
                );
              }
              return const DetailsRowWidgetShimmer();
            },
          ),
        ],
      ),
    );
  }
}
