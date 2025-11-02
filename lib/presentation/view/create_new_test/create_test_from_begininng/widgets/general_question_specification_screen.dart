import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/program_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class GeneralQuestionSpecificationScreen extends StatelessWidget {
  const GeneralQuestionSpecificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return BlocBuilder<ProgramsCubit, ProgramsState>(
      builder: (context, state) {
        var programCubit = context.read<ProgramsCubit>();
        var createNewTestCubit = context.read<CreateNewTestCubit>();
        return Column(
          children: [
            Expanded(
              child: Form(
                key: cubit.generalQuestionSpecificationFormKey,
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  children: [
                    40.ph,
                    programCubit.getProgramsLoader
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
                                  child: ProgramBottomSheetItem(
                                    cubit: createNewTestCubit,
                                  ),
                                ),
                              );
                            },
                            child: AbsorbPointer(
                              child: TitledFormFieldItem(
                                validator: customValidation,
                                enabled: true,
                                controller:
                                    createNewTestCubit.programTitleController,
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
                          ),
                    12.ph,
                    TitledFormFieldItem(
                      validator: customValidation,
                      controller: cubit.titleController,
                      formfieldHintText: "اكتب اسم الاختبار هنا",
                      titleText: "اسم الاختبار",
                      iconWidget: 0.ph,
                    ),
                    12.ph,
                    TitledFormFieldItem(
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: customValidation,
                      controller: cubit.numberOfQuestion,
                      formfieldHintText: "اكتب عدد الأسئلة هنا",
                      titleText: "عدد الأسئلة",
                      iconWidget: 0.ph,
                    ),
                    12.ph,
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
                            var date = formatDateToYearMonthDay(value);

                            cubit.deadlineController.text = date
                                .toString()
                                .substring(0, 11);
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
                          controller: cubit.deadlineController,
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
                    32.ph,
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
