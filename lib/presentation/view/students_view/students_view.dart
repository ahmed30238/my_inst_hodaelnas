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
import 'package:intl/intl.dart';

import '../../../data/models/home/get_my_students_model/get_my_students_model.dart'; 

class StudentsView extends StatefulWidget {
  const StudentsView({super.key});

  @override
  State<StudentsView> createState() => _StudentsViewState();
}

class _StudentsViewState extends State<StudentsView>
    with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();

  late final DateFormat _dateFormatter;

  @override
  void initState() {
    super.initState();
    _dateFormatter = DateFormat('yyyy-MM-dd');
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
    final lang = context.loc!;
    final cubit = StudentsCubit.get(context);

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
      body: BlocBuilder<StudentsCubit, StudentsState>(
        builder: (context, state) {
          // معالجة حالة الخطأ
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
    );
  }

  // ✨ Error State Widget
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
          Text(lang.dataLoadError, style: TextStyle(fontSize: 16.sp)),
          8.ph,
          Text(
            errorMessage,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          24.ph,
          ElevatedButton(
            onPressed: () => cubit.getMyStudents(context),
            child: Text(lang.retry),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(dynamic lang) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: NoDataAnimatedImageWidget(message: lang.noRegisteredStudents),
        ),
      ],
    );
  }

  Widget _buildStudentsList(
    List<DatumModel>? students,
    dynamic lang,
    StudentsCubit cubit,
  ) {
    return Column(
      children: [
        15.ph,
        CustomTextFormField(
          controller: _searchController,
          hintText: lang.searchHint,
          prefixIconWidget: const PrefixSearchFormField(),
          suffixIconWidget: const SuffixMenuFormField(),
          onChanged: (value) {},
        ),
        24.ph,
        const TitleRowWidget(),
        Expanded(
          child: ListView.separated(
            itemCount: students?.length ?? 0,
            // ✨ Performance optimization
            cacheExtent: 200,
            physics: const BouncingScrollPhysics(),
            separatorBuilder: (context, index) =>
                const SeparatedWidget(verticalPadding: 0),
            itemBuilder: (context, index) {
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
    StudentModel? student = studentData?.student;
    final program = studentData?.program;

    final studentImage = student?.image ?? "";
    final studentName = _buildStudentName(student);
    final studentAge = _buildStudentAge(student?.age, lang);
    final nextAppointmentDate = _formatNextSession(program?.nextSession);
    final programTitle = program?.title ?? "—";
    final programId = program?.id ?? 0;
    final userId = student?.id ?? 0;

    return DetailsRowWidget(
      image: studentImage,
      name: studentName,
      age: studentAge,
      nextAppointment: nextAppointmentDate,
      program: programTitle,
      onTap: () => _navigateToStudentData(
        programId: programId,
        userId: userId,
        cubit: cubit,
      ),
    );
  }

  String _buildStudentName(StudentModel? student) {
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
      return _dateFormatter.format(nextSession);
    } catch (e) {
      return '${nextSession.year}-${nextSession.month.toString().padLeft(2, '0')}-${nextSession.day.toString().padLeft(2, '0')}';
    }
  }

  void _navigateToStudentData({
    required int programId,
    required int userId,
    required StudentsCubit cubit,
  }) {
    Navigator.pushNamed(
      context,
      RoutePaths.studentDataScreenPath,
      arguments: {"cubit": cubit, "programId": programId, "userId": userId},
    );
  }
}
