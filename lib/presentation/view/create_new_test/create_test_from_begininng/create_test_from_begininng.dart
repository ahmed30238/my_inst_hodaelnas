import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_dialog.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/titled_dropdown.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/question_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quick_log/quick_log.dart';

class CreateTestFromBegininng extends StatefulWidget {
  // final TextEditingController controller;

  const CreateTestFromBegininng({
    super.key,
    // required this.controller,
  });

  @override
  State<CreateTestFromBegininng> createState() =>
      _CreateTestFromBegininngState();
}

class _CreateTestFromBegininngState extends State<CreateTestFromBegininng> {
  @override
  void initState() {
    ProgramsCubit.get(context).getPrograms();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var programs = ProgramsCubit.get(context).getProgramEntities?.data;
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "إنشاء إختبار من البداية",
        leadingText: "عودة",
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                40.ph,
                TitledDropDownField(
                  items: List.generate(
                    programs!.length,
                    (index) {
                      Logger logger = const Logger("dsfsdfsdf");
                      return DropdownMenuItem(
                        onTap: () {
                      logger.info(programs[index].id);
                          cubit.programIdMethod(programs[index].id ?? 0);
                        },
                        value: programs[index].id,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            programs[index].title ?? "",
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 15,
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  // programs?.map((ProgramDatum value) {
                  //   var programId = value.id;

                  //   print("p id is ${programId}");

                  // }).toList(),
                  hintText: "أختر البرنامج",
                  title: "أختر البرنامج التابع لهذا الإختبار",
                ),
                32.ph,
                QuestionTitleItem(
                  withOutBtn: true,
                  text1Btn: "",
                  text2Btn: "",
                  btnWidth1: 50.w,
                  btnWidth2: 50.w,
                ),
                8.ph,
                QuestionAreaItem(
                  controller: TextEditingController(),
                  qText:
                      "مثال :هذا النص هو مثال لنص يمكن أن يستبدل  مثال :هذا النص هو مثال لنص يمكن أن يستبدل ؟",
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: 62.w,
                    child: CustomMaterialButton(
                      text: "أختر",
                      onPressed: () {
                        Navigator.pushNamed(
                          arguments: cubit,
                          context,
                          RoutePaths.questionSpecificationsScreen,
                        );
                      },
                      radius: 8.r,
                      width: 62.w,
                      height: 29.h,
                      color: MainColors.lightblue,
                      textColor: MainColors.blueTextColor,
                    ),
                  ),
                )
              ],
            ),
          ),
          8.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CustomElevatedButton(
              text: "نشر",
              onPressed: () {
                showAdaptiveDialog(
                  context: context,
                  builder: (context) => CustomDialog(
                    title: "لا يمكن النشر ",
                    subTitle: "برجاء إختيار علي الأقل سوال وإجابة",
                    width: 298.w,
                    height: 282.h,
                    image: MyImages.randomPaperBag,
                  ),
                );
              },
              radius: 16.r,
              elevatedButtonheight: 48.h,
              color: MainColors.blueTextColor,
            ),
          ),
          32.ph,
        ],
      ),
    );
  }
}
