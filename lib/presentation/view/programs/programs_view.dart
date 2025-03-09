import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/teacher_program_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProgramsView extends StatelessWidget {
  ProgramsView({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      appBar: MainAppBar(
        rightNoification: false,
        leadingTitle: "البرامج",
        isCentered: true,
        onDrawerTap: () => _scaffoldKey.currentState!.openDrawer(),
        customactions: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
            child: InkWell(
              onTap: () => Navigator.pushNamed(
                context,
                RoutePaths.chatsViewPath,
              ),
              child: IconsContainer(
                iconWidget: SvgPicture.asset(
                  MyImages.messages,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            16.ph,
            CustomTextFormField(
              hintText: "أكتب للبحث",
              prefixIconWidget: const PrefixSearchFormField(),
              suffixIconWidget: Padding(
                padding: EdgeInsets.symmetric(horizontal: 17.w),
                child: SvgPicture.asset(
                  fit: BoxFit.scaleDown,
                  MyImages.formFieldMenu,
                ),
              ),
            ),
            24.ph,
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) => TeacherProgramContainer(
                  onTap: () =>
                      Navigator.pushNamed(context, RoutePaths.courseView),
                  width: double.infinity,
                  elevation: 0,
                ),
                itemCount: 3,
                separatorBuilder: (context, index) => 12.ph,
              ),
            )
          ],
        ),
      ),
    );
  }
}
