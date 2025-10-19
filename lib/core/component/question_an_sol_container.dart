import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/component/voice_message_widget.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/buid_attachment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

//
class QuestionAndSolutionContainer extends StatelessWidget {
  final String mark;
  final String question;
  final String answer;
  final List<String> attachements;
  final TestsAndDeliveryCubit cubit;
  final String? instructorNote;
  final String? studentVoiceNote;
  final String? instructorVoiceNote;
  const QuestionAndSolutionContainer({
    super.key,
    required this.mark,
    required this.question,
    required this.answer,
    required this.attachements,
    required this.cubit,
    this.instructorNote,
    this.instructorVoiceNote,
    this.studentVoiceNote,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      height: 435.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: MainColors.inputFill,
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            16.ph,
            SizedBox(
              height: 29.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    lang.deliveryText,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.primary,
                    ),
                  ),
                  TextedContainer(
                    text: "10 : $mark",
                    radius: 16.r,
                    width: 85.w,
                    height: 29.h,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 44.h,
              child: CustomTextFormField(
                hintText: question,
                enabled: false,
                disabledBorder: const UnderlineInputBorder(),
              ),
            ),
            16.ph,
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                lang.studentAnswer,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                  color: MainColors.onSurfaceSecondary,
                ),
              ),
            ),
            8.ph,
            Text(
              answer,
              style: MainTextStyle.boldTextStyle(fontSize: 14),
            ),
            8.ph,
            Text(
              lang.studentAttachments,
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
            16.ph,
            buildAttachments(
              attachements,
              cubit: cubit,
              title: question, context: context,
            ),
            16.ph,
            if (studentVoiceNote != null)
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  decoration: BoxDecoration(
                    color: MainColors.surfaceVariant,
                    borderRadius: 12.cr,
                  ),
                  height: 40.h,
                  child: VoiceMessageWidget(
                    activeSliderColor: MainColors.primary,
                    areaWidth: 260.w,
                    width: 170.w,
                    audioUrl: studentVoiceNote!,
                    backgroundColor: MainColors.transparent,
                  ),
                ),
              ),
            8.ph,
            if (instructorVoiceNote != null || instructorNote != null)
              Row(
                children: [
                  SvgPicture.asset(
                    MyImages.copyDocument,
                    colorFilter: ColorFilter.mode(
                      MainColors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                  8.pw,
                  Text(
                    lang.answerEvaluation,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSecondary,
                    ),
                  ),
                ],
              ),
            12.ph,
            if (instructorVoiceNote != null)
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  decoration: BoxDecoration(
                    color: MainColors.surfaceVariant,
                    borderRadius: 12.cr,
                  ),
                  height: 40.h,
                  child: VoiceMessageWidget(
                    audioUrl: instructorVoiceNote!,
                    backgroundColor: MainColors.transparent,
                  ),
                ),
              ),
            10.ph,
            if (instructorNote != null)
              Text(
                instructorNote!,
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                ),
              ),
            9.ph,
          ],
        ),
      ),
    );
  }
}
