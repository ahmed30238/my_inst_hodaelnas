// import 'package:eazifly/core/component/custom_appbar.dart';
// import 'package:eazifly/core/component/custom_elevated_btn.dart';
// import 'package:eazifly/core/extensions/num_extentions.dart';
// import 'package:eazifly/core/extensions/widgets_extensions.dart';
// import 'package:eazifly/core/theme/colors/main_colors.dart';
// import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
// import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/chosen_questions_screen/wdgets/chosen_qustion_and_answer_container.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class ChosenQuestionsScreen extends StatelessWidget {
//   const ChosenQuestionsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var cubit = CreateTestFromBeginningCubit.get(context);
//     return Scaffold(
//       appBar: CustomAppBar(
//         mainTitle: "إنشاء إختبار من البداية",
//         leadingText: "عودة",
//         leadingIcon: Icons.arrow_back_ios,
//         onLeadinTap: () => Navigator.pop(context),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView(
//               children: [
//                 32.ph,
//                 ListView.separated(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemBuilder: (context, index) => 
//                   //! should be an empty list filled with chosen data
//                       ChosenQusetionAndAnswerContainer(
//                         essayQuestionController: TextEditingController(),
//                     controller: cubit.questionController,
//                     difficultyLevel: cubit.difficultyLevel[index],
//                     qType: cubit.chosenType[index],
//                   ),
//                   separatorBuilder: (context, index) => 32.ph,
//                   itemCount: cubit.chosenType.length,
//                 ),
//                 24.ph,
//                 Align(
//                   alignment: Alignment.center,
//                   child: CustomElevatedButton(
//                     elevatedButtonWidth: 149.w,
//                     elevatedButtonheight: 40.h,
//                     color: MainColors.blueTextColor,
//                     textSize: 16,
//                     radius: 16.r,
//                     text: "أضافة سوال أخر",
//                     onPressed: () {},
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             padding: EdgeInsets.only(
//               right: 16.w,
//               left: 16.w,
//               top: 8.h,
//               bottom: 32.h,
//             ),
//             color: MainColors.white,
//             child: CustomElevatedButton(
//               text: "نشر",
//               onPressed: !cubit.postQuestionLoader
//                   ? () {
//                       cubit.postQuestion();
//                     }
//                   : () {},
//               radius: 16,
//               color: MainColors.blueTextColor,
//               child: cubit.postQuestionLoader
//                   ? const CircularProgressIndicator.adaptive().center()
//                   : null,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
