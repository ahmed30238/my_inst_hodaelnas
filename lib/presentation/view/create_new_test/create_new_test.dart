import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreateNewTest extends StatelessWidget {
  const CreateNewTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "الاختبارات و التسليمات",
        leadingText: "عودة",
        onLeadinTap: () => Navigator.pop(context),
        leadingIcon: Icons.arrow_back_ios,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            100.ph,
            ...List.generate(
              2,
              (index) {
                return Column(
                  children: [
                    TextedImageContainer(
                      text: index == 0
                          ? "إنشاء من بنك أسئلة"
                          : " إنشاء من البداية",
                      image:
                          index == 0 ? MyImages.manyPapers : MyImages.onePaper,
                      onTap: () => Navigator.pushNamed(
                        arguments: CreateNewTestCubit.get(context),
                        context,
                        index == 0
                            ? RoutePaths.createTestFromQuestionsBank
                            : RoutePaths.createTestFromBegininng,
                      ),
                    ),
                    index == 0 ? 32.ph : 0.ph,
                  ],
                );
              },
            ),
            const Spacer(),
            CustomElevatedButton(
              text: "إختيار",
              onPressed: () {},
              elevatedButtonheight: 48.h,
              color: MainColors.blueTextColor,
              radius: 16.r,
            ),
            32.ph,
          ],
        ),
      ),
    );
  }
}

class TextedImageContainer extends StatelessWidget {
  final String image;
  final String text;
  final VoidCallback onTap;
  const TextedImageContainer({
    super.key,
    required this.image,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 180.h,
        width: 200.w,
        decoration: BoxDecoration(
          color: MainColors.formFieldgrayfillColor,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SvgPicture.asset(
              image,
            ),
            Text(
              text,
              style: MainTextStyle.boldTextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
