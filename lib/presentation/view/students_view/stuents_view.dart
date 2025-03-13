import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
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
            child: ListView.builder(
              itemBuilder: (context, index) => DetailsRowWidget(
                onTap: () => Navigator.pushNamed(
                  context,
                  RoutePaths.studentDataScreenPath,
                ),
              ),
              itemCount: 5,
            ),
          ),
          // const
        ],
      ),
    );
  }
}

class DetailsRowWidget extends StatelessWidget {
  final VoidCallback onTap;

  const DetailsRowWidget({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          12.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SizedBox(
              height: 50.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const StudentTitle(),
                  SizedBox(
                    width: 110.w,
                    child: Text(
                      textAlign: TextAlign.center,
                      "التسويق الرقمي",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.blackText,
                      ),
                    ),
                  ),
                  // 20.pw,
                  SizedBox(
                    width: 110.w,
                    child: Text(
                      textAlign: TextAlign.center,
                      "20 يناير 2024",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.blackText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider()
        ],
      ),
    );
  }
}

class StudentTitle extends StatelessWidget {
  const StudentTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImageContainer(
            containerWidth: 40.w,
            containerHeight: 40.h,
            radius: 16.r,
          ),
          8.pw,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "محمود عمر",
                  overflow: TextOverflow.ellipsis,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.blackText,
                  ),
                ),
                4.ph,
                Text(
                  "16 agee",
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 12,
                    color: MainColors.grayTextColors,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class TitleRowWidget extends StatelessWidget {
  const TitleRowWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 33.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 120.w,
              child: Center(
                child: Text(
                  "إسم الطالب",
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 11,
                    color: MainColors.grayTextColors,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 100.w,
              child: Center(
                child: Text(
                  "البرنامج",
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 11,
                    color: MainColors.grayTextColors,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 100.w,
              child: Center(
                child: Text(
                  " الموعد القادم",
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 11,
                    color: MainColors.grayTextColors,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
