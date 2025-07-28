import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// class EditQuestionView extends StatelessWidget {
//   const EditQuestionView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16.w),
//       child: ListView(
//         children: [
//           33.ph,
//           Row(
//             children: [
//               const Icon(
//                 Icons.bookmark_added_sharp,
//                 color: Color(0xFF2563EB),
//               ),
//               8.pw,
//               Text(
//                 "السوال 1",
//                 style: MainTextStyle.boldTextStyle(
//                     color: Colors.blue, fontSize: 14),
//               ),
//             ],
//           ),
//           8.ph,
//           Material(
//             elevation: 1,
//             child: Container(
//               width: 343.w,
//               height: 64.h,
//               color: const Color(0xffE5E7EB).withOpacity(.4),
//               child: Padding(
//                 padding: EdgeInsets.all(12.r),
//                 child: Text(
//                   "مثال :هذا النص هو مثال لنص يمكن أن يستبدل  مثال :هذا النص هو مثال لنص يمكن أن يستبدل ؟",
//                   style: MainTextStyle.boldTextStyle(fontSize: 13),
//                 ),
//               ),
//             ),
//           ),
//           20.ph,
//           Row(
//             children: [
//               const Text("الإجابة"),
//               const Spacer(),
//               CustomMaterialButton(
//                 onPressed: () {},
//                 text: "مقالي",
//                 width: 68.w,
//               ),
//               8.pw,
//               CustomMaterialButton(
//                 onPressed: () {},
//                 text: "متوسط",
//                 width: 75.w,
//               ),
//             ],
//           ),
//           8.ph,
//           Material(
//             elevation: 1,
//             child: Container(
//               width: 343.w,
//               height: 64.h,
//               color: const Color(0xffE5E7EB).withOpacity(.4),
//               child: Padding(
//                 padding: EdgeInsets.all(12.r),
//                 child: Text(
//                   "مثال :هذا النص هو مثال لنص يمكن أن يستبدل  مثال :هذا النص هو مثال لنص يمكن أن يستبدل ؟",
//                   style: MainTextStyle.boldTextStyle(fontSize: 13),
//                 ),
//               ),
//             ),
//           ),
//           56.ph,
//           Row(
//             children: [
//               const Icon(
//                 Icons.bookmark_added_sharp,
//                 color: Color(0xFF2563EB),
//               ),
//               8.pw,
//               Text(
//                 "السوال 2",
//                 style: MainTextStyle.boldTextStyle(
//                     color: Colors.blue, fontSize: 14),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               const Text("الإجابة"),
//               const Spacer(),
//               Container(
//                 width: 117.w,
//                 height: 28.h,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10.r),
//                   color: const Color(0xffEAF0FD),
//                 ),
//                 child: Center(
//                   child: Text(
//                     "أختيار من متعدد",
//                     style: MainTextStyle.boldTextStyle(
//                       color: const Color(0xff2563EB),
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//               ),
//               CustomMaterialButton(
//                 onPressed: () {},
//                 text: "صعب جدا",
//                 width: 90.w,
//               ),
//               8.pw,
//             ],
//           ),
//           12.ph,
//           ...List.generate(
//             4,
//             (index) => Padding(
//               padding: EdgeInsets.symmetric(vertical: 6.h),
//               child: InkWell(
//                 onTap: () {},
//                 child: MultipleChoiceWidget(
//                   isSelected: false,
//                   controller: TextEditingController(),
//                   symbol: answersSymbols[index],
//                 ),
//               ),
//             ),
//           ),
//           10.ph,
//         ],
//       ),
//     );
//   }
// }

var answersSymbols = [
  "ا",
  "ب",
  "ج",
  "د",
];

class MultipleChoiceWidget extends StatelessWidget {
  final bool isSelected;
  final String symbol;
  final TextEditingController controller;
  final bool enabled;
  final String? Function(String?)? validator;
  final double? width;
  const MultipleChoiceWidget({
    super.key,
    required this.symbol,
    required this.isSelected,
    this.enabled = true,
    required this.controller,
    this.validator,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 36.w,
          height: 36.h,
          decoration: BoxDecoration(
            color: isSelected
                ? MainColors.lightblue
                : MainColors.veryLightGrayFormField,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(
            child: Text(
              symbol,
              style: MainTextStyle.mediumTextStyle(fontSize: 15),
            ),
          ),
        ),
        7.pw,
        Material(
          elevation: 1,
          child: Container(
            width: width ?? 290.w,
            height: 64.h,
            color: isSelected
                ? MainColors.lightblue
                : MainColors.veryLightGrayFormField,
            child: Align(
              alignment: Alignment.centerRight,
              child: CustomTextFormField(
                  controller: controller,
                  enabled: enabled,
                  filled: true,
                  filledColor: !isSelected
                      ? MainColors.formFieldgrayfillColor
                      : MainColors.lightblue,
                  validator: validator,
                  hintText: "اكتب الاختيار واختر الاجابة الصحيحة"),
            ),
          ),
        ),
      ],
    );
  }
}
