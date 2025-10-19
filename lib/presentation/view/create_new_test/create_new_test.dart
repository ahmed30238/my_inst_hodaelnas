import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateNewTest extends StatelessWidget {
  final int programId;

  const CreateNewTest({super.key, required this.programId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "الاختبارات و التسليمات",
        leadingText: "عودة",
        onLeadinTap: () => Navigator.pop(context),
        leadingIcon: Icons.arrow_back_ios,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ...List.generate(2, (index) {
            return Center(
              child: TextedImageContainer(
                text: index == 0 ? "إنشاء من بنك أسئلة" : " إنشاء من البداية",
                image: index == 0 ? MyImages.manyPapers : MyImages.onePaper,
                onTap: () => Navigator.pushNamed(
                  arguments: index == 0
                      ? {
                          "cubit": context.read<CreateNewTestCubit>(),
                          "programId": programId,
                        }
                      : null,
                  context,
                  index == 0
                      ? RoutePaths.createTestFromQuestionsBank
                      : RoutePaths.createTestFromBegininng,
                ),
              ),
            );
            // index == 0 ? 32.ph : 0.ph,
          }),
        ],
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
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        height: 180.h,
        width: 200.w,
        decoration: BoxDecoration(
          color: MainColors.background,
          borderRadius: 24.cr,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AvatarImage(imageUrl: image, width: 80.w, height: 80.h),
            Text(text, style: MainTextStyle.boldTextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
