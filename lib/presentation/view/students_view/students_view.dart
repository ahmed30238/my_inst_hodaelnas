import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/enums/search_by_enum.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/general_entities/student_entities.dart';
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

import '../../../core/search_system/search_config.dart';
import '../../../data/models/home/get_my_students_model/get_my_students_model.dart';

class StudentsView extends StatefulWidget {
  const StudentsView({super.key});

  @override
  State<StudentsView> createState() => _StudentsViewState();
}

class _StudentsViewState extends State<StudentsView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late final StudentsCubit cubit;

  @override
  void initState() {
    cubit = StudentsCubit.get(context);

    super.initState();
    cubit.getMyStudents(context: context);
    cubit.studentsScrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (cubit.studentsScrollController.position.pixels >=
        cubit.studentsScrollController.position.maxScrollExtent * 0.8) {
      cubit.loadMoreStudents(context: context);
    }
  }

  @override
  void dispose() {
    cubit.studentsScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;

    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      appBar: MainAppBar(
        rightNoification: false,
        leadingTitle: lang.students,
        onDrawerTap: () => _scaffoldKey.currentState!.openDrawer(),
        customactions: [
          InkWell(
            onTap: () => Navigator.pushNamed(context, RoutePaths.chatsViewPath),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: AppbarIconWidget(
                iconWidget: SvgPicture.asset(
                  MyImages.messages,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          BlocBuilder<StudentsCubit, StudentsState>(
            builder: (context, state) {
              return Padding(
                padding: EdgeInsets.only(top: 15.h),
                child: CustomTextFormField(
                  controller: cubit.searchController,
                  hintText:
                      cubit.studentSearchType == SearchByEnum.name.requestValue
                      ? lang.searchHint
                      : 'ابحث برقم التليفون',
                  prefixIconWidget: const PrefixSearchFormField(),
                  suffixIconWidget: SuffixMenuFormField(
                    onTap: () {
                      context.showSearchMenu<StudentsCubit>(
                        config: SearchConfig(
                          availableTypes: [
                            SearchByEnum.name,
                            SearchByEnum.phone,
                          ],
                        ),
                      );
                    },
                  ),
                  onChanged: (value) {
                    if (cubit.studentsEntities == null) return;
                    if (value.length >= 3) {
                      if (cubit.studentSearchType ==
                          SearchByEnum.name.requestValue) {
                        cubit.getMyStudents(context: context, name: value);
                      } else {
                        cubit.getMyStudents(context: context, phone: value);
                      }
                    } else if (value.isEmpty) {
                      cubit.getMyStudents(context: context);
                    }
                  },
                ),
              );
            },
          ),
          24.ph,
          Expanded(
            child: BlocBuilder<StudentsCubit, StudentsState>(
              builder: (context, state) {
                if (state is GetMyStudentsErrorState) {
                  return _buildErrorState(lang, state.errorMessage, cubit);
                }

                if (cubit.getStudentsLoader) {
                  return const DetailsRowWidgetShimmer();
                }

                final students = cubit.studentsEntities?.data;

                if (students == null || students.isEmpty) {
                  return _buildEmptyState(lang);
                }

                return _buildStudentsList(students, lang, cubit);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(
    dynamic lang,
    String errorMessage,
    StudentsCubit cubit,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64.w, color: Colors.red),
          16.ph,
          Text(
            lang.dataLoadError,
            style: MainTextStyle.boldTextStyle(fontSize: 16.sp),
          ),
          8.ph,
          Text(
            errorMessage,
            style: MainTextStyle.boldTextStyle(
              fontSize: 14.sp,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          24.ph,
          ElevatedButton(
            onPressed: () => cubit.getMyStudents(context: context),
            child: Text(lang.retry),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(dynamic lang) {
    return Center(
      child: NoDataAnimatedImageWidget(message: lang.noRegisteredStudents),
    );
  }

  Widget _buildStudentsList(
    List<DatumModel>? students,
    dynamic lang,
    StudentsCubit cubit,
  ) {
    return Column(
      children: [
        const TitleRowWidget(),
        Expanded(
          child: ListView.separated(
            controller: cubit.studentsScrollController,
            itemCount:
                (students?.length ?? 0) +
                (cubit.studentsPagination.isLoadingMore ? 1 : 0),
            cacheExtent: 200,
            physics: const BouncingScrollPhysics(),
            separatorBuilder: (context, index) {
              if (cubit.studentsPagination.isLoadingMore &&
                  index == students!.length - 1) {
                return const SizedBox.shrink();
              }
              return const SeparatedWidget(verticalPadding: 0);
            },
            itemBuilder: (context, index) {
              if (index == students?.length) {
                return buildLoadingMoreIndicator();
              }
              return _buildStudentItem(students?[index], cubit, context);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStudentItem(
    DatumModel? studentData,
    StudentsCubit cubit,
    BuildContext context,
  ) {
    var lang = context.loc!;
    GeneralStudentEntity? student = studentData?.student;
    final program = studentData?.program;

    final studentImage = student?.image ?? "";
    final studentName = _buildStudentName(student);
    final studentAge = _buildStudentAge(student?.age.toString(), lang);
    final nextAppointmentDate = _formatNextSession(program?.nextSession);
    final programTitle = program?.title ?? "—";
    final programId = program?.id ?? 0;
    final userId = student?.id ?? 0;
    final userSubscriptionId =
        student?.userSubscriptions
            ?.firstWhere(
              (element) => element.userSubscriptionStatus == "active",
            )
            .userSubscriptionId ??
        0;

    return DetailsRowWidget(
      image: studentImage,
      name: studentName,
      age: studentAge,
      nextAppointment: nextAppointmentDate,
      program: programTitle,
      onTap: () => _navigateToStudentData(
        programId: programId,
        userId: userId,
        userSubscriptionId: userSubscriptionId,
      ),
    );
  }

  String _buildStudentName(GeneralStudentEntity? student) {
    if (student == null) return '';

    final firstName = student.firstName?.trim() ?? '';
    final lastName = student.lastName?.trim() ?? '';

    if (firstName.isEmpty && lastName.isEmpty) return '';
    if (firstName.isEmpty) return lastName;
    if (lastName.isEmpty) return firstName;

    return '$firstName $lastName';
  }

  String _buildStudentAge(String? age, dynamic lang) {
    if (age == null || int.tryParse(age)! <= 0) return '—';
    return '$age ${lang.year}';
  }

  String _formatNextSession(DateTime? nextSession) {
    if (nextSession == null) return '—';

    try {
      return formatDateToYearMonthDay(nextSession).substring(0, 11);
    } catch (e) {
      return '${nextSession.year}-${nextSession.month.toString().padLeft(2, '0')}-${nextSession.day.toString().padLeft(2, '0')}';
    }
  }

  void _navigateToStudentData({
    required int programId,
    required int userId,
    required int userSubscriptionId,
  }) {
    Navigator.pushNamed(
      context,
      RoutePaths.studentDataScreenPath,
      arguments: {
        "programId": programId,
        "userId": userId,
        "userSubscriptionId": userSubscriptionId,
      },
    );
  }
}

Widget buildLoadingMoreIndicator() {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 16.h),
    child: const Center(child: DetailsRowWidgetLoader()),
  );
}
