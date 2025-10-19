import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/difficulty_level.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/program_bottom_sheet.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/submit_quiz_specification_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreateTestFromQuestionBankBody extends StatelessWidget {
  const CreateTestFromQuestionBankBody({super.key});

  @override
  Widget build(BuildContext context) {
    // var programs = ProgramsCubit.get(context).getProgramEntities?.data;
    var cubit = CreateNewTestCubit.get(context);
    return Column(
      children: [
        Expanded(
          child: Form(
            key: cubit.questionsSpecificationsForm,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                40.ph,
                BlocBuilder<ProgramsCubit, ProgramsState>(
                  builder: (context, state) {
                    var programCubit = context.read<ProgramsCubit>();
                    return programCubit.getProgramsLoader
                        ? const LinearProgressIndicator()
                        : GestureDetector(
                            onTap: () {
                              showModalSheet(
                                isFixedSize: true,
                                minHeight: 408.h,
                                maxHeight: 408.h,
                                context,
                                widget: BlocProvider.value(
                                  value: cubit,
                                  child: ProgramBottomSheetItem(cubit: cubit),
                                ),
                              );
                            },
                            child: AbsorbPointer(
                              child: TitledFormFieldItem(
                                validator: customValidation,
                                controller: cubit.programTitleController,
                                suffIcon: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                  ),
                                  child: SvgPicture.asset(MyImages.arrowDown),
                                ),
                                formfieldHintText: "أختر البرنامج",
                                titleText: "أختر البرنامج التابع لهذا الإختبار",
                                iconWidget: 0.ph,
                              ),
                            ),
                          );
                  },
                ),
                40.ph,
                TitledFormFieldItem(
                  validator: customValidation,
                  controller: cubit.quizTitleController,
                  titleText: "عنوان الاختبار",
                  formfieldHintText: "أدخل عنوان الاختبار هنا",
                  iconWidget: 0.ph,
                ),
                40.ph,
                TitledFormFieldItem(
                  validator: customValidation,
                  controller: cubit.numberOfQuestionController,
                  titleText: "أختر عدد الأسئلة",
                  formfieldHintText: "أدخل عدد الأسئلة هنا",
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  iconWidget: 0.ph,
                ),
                40.ph,
                // TitledFormFieldItem(  //! this part is cancelled
                //   controller: cubit.quizFinalDegreeController,
                //   titleText: "الدرجة النهائية للإختبار",
                //   formfieldHintText: "أدخل الدرجة النهائية للإختبار هنا",
                //   iconWidget: 0.ph,
                // ),
                // 40.ph,
                Text(
                  "مدي صعوبة الأسئلة",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.onSecondary,
                  ),
                ),
                8.ph,
                BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
                  builder: (context, state) {
                    return DifficultyLevelWidget(
                      cubit: CreateNewTestCubit.get(context),
                    );
                  },
                ),
                40.ph,
                GestureDetector(
                  onTap: () => showModalSheet(
                    minHeight: 400.h,
                    isFixedSize: true,
                    maxHeight: 400.h,
                    context,
                    widget: CalendarDatePicker(
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2030),
                      onDateChanged: (value) {
                        var formattedDate = formatDateToYearMonthDay(
                          value,
                        ).substring(0, 11);
                        cubit.deadLineController.text = formattedDate;
                      },
                    ),
                  ),
                  child: AbsorbPointer(
                    child: TitledFormFieldItem(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "required";
                        }
                        return null;
                      },
                      controller: cubit.deadLineController,
                      iconWidget: 0.ph,
                      titleText: "الموعد النهائي للتسليم",
                      formfieldHintText: "مثال : ",
                      suffIcon: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: SvgPicture.asset(MyImages.calender),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        8.ph,
        SubmitQuizSpecificationBtn(cubit: cubit),
        32.ph,
      ],
    );
  }
}
