import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:eazifly/presentation/view/students_view/widgets/details_row_widget.dart';
import 'package:eazifly/presentation/view/students_view/widgets/title_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentsView extends StatelessWidget {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  StudentsView({super.key});

  @override
  Widget build(BuildContext context) {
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
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => DetailsRowWidget(
                onTap: () => Navigator.pushNamed(
                  context,
                  RoutePaths.studentDataScreenPath,
                ),
              ),
              separatorBuilder: (context, index) => const SeparatedWidget(
                verticalPadding: 0,
              ),
              itemCount: 5,
            ),
          ),
        ],
      ),
    );
  }
}





