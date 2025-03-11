import 'package:eazifly/core/component/custom_drop_down.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditQuestionView extends StatelessWidget {
  const EditQuestionView({super.key});

  @override
  Widget build(BuildContext context) {
    var years = [];
    for (var i = 2000; i <= 2050; i++) {
      years.add("$i");
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: ListView(
        children: [
          33.ph,
          Row(
            children: [
              const Icon(
                Icons.bookmark_added_sharp,
                color: Color(0xFF2563EB),
              ),
              8.pw,
              Text(
                "السوال 1",
                style: MainTextStyle.boldTextStyle(
                    color: Colors.blue, fontSize: 14),
              ),
            ],
          ),
          DropdownButtonFormField(
            hint: Text("data"),
            items: years
                .map(
                  (e) => DropdownMenuItem(value: e, child: Text("$e")),
                )
                .toList(),
            onChanged: (value) {},
          ),
          CustomizedDropdownWidget(
            hintText: 'hintText',
            hintStyle: TextStyle(color: Colors.white),
            items: years
                .map(
                  (e) => DropdownMenuItem(value: e, child: Text("$e")),
                )
                .toList(),
            onChanged: (val) {},
          ),
          8.ph,
          Material(
            elevation: 1,
            child: Container(
              width: 343.w,
              height: 64.h,
              color: const Color(0xffE5E7EB).withOpacity(.4),
              child: Padding(
                padding: EdgeInsets.all(12.r),
                child: Text(
                  "مثال :هذا النص هو مثال لنص يمكن أن يستبدل  مثال :هذا النص هو مثال لنص يمكن أن يستبدل ؟",
                  style: MainTextStyle.boldTextStyle(fontSize: 13),
                ),
              ),
            ),
          ),
          20.ph,
          Row(
            children: [
              const Text("الإجابة"),
              const Spacer(),
              CustomMateralButton(
                onPressed: () {},
                text: "مقالي",
                width: 68.w,
              ),
              8.pw,
              CustomMateralButton(
                onPressed: () {},
                text: "متوسط",
                width: 75.w,
              ),
            ],
          ),
          8.ph,
          Material(
            elevation: 1,
            child: Container(
              width: 343.w,
              height: 64.h,
              color: const Color(0xffE5E7EB).withOpacity(.4),
              child: Padding(
                padding: EdgeInsets.all(12.r),
                child: Text(
                  "مثال :هذا النص هو مثال لنص يمكن أن يستبدل  مثال :هذا النص هو مثال لنص يمكن أن يستبدل ؟",
                  style: MainTextStyle.boldTextStyle(fontSize: 13),
                ),
              ),
            ),
          ),
          56.ph,
          Row(
            children: [
              const Icon(
                Icons.bookmark_added_sharp,
                color: Color(0xFF2563EB),
              ),
              8.pw,
              Text(
                "السوال 2",
                style: MainTextStyle.boldTextStyle(
                    color: Colors.blue, fontSize: 14),
              ),
            ],
          ),
          Row(
            children: [
              const Text("الإجابة"),
              const Spacer(),
              Container(
                width: 117.w,
                height: 28.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: const Color(0xffEAF0FD),
                ),
                child: Center(
                  child: Text("أختيار من متعدد",
                      style: MainTextStyle.boldTextStyle(
                          color: const Color(0xff2563EB), fontSize: 14)),
                ),
              ),
              CustomMateralButton(
                onPressed: () {},
                text: "صعب جدا",
                width: 90.w,
              ),
              8.pw,
              // CustomElevatedButton(
              //   text: "أختيار من متعدد",
              //   width: 117.w,
              // ),
            ],
          ),
          12.ph,
          ...List.generate(
            4,
            (index) => Padding(
              padding: EdgeInsets.symmetric(vertical: 6.h),
              child: InkWell(
                onTap: () {},
                child: AnswersWidget(
                  isSelected: false,
                  symbol: answersSymbosl[index],
                ),
              ),
            ),
          ),
          10.ph,
        ],
      ),
    );
  }
}

var answersSymbosl = [
  "ا",
  "ب",
  "ج",
  "د",
];

class AnswersWidget extends StatelessWidget {
  final bool isSelected;
  final String symbol;
  const AnswersWidget({
    super.key,
    required this.symbol,
    required this.isSelected,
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
            color: isSelected ? MainColors.lightblue : MainColors.veryLightGrayFormField,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(
            child: Text(
              symbol,
              style: MainTextStyle.mediumTextStyle(fontSize: 15),
            ),
          ),
        ),
        8.pw,
        Material(
          elevation: 1,
          child: Container(
            width: 299.w,
            height: 64.h,
            color: isSelected ? MainColors.lightblue :  MainColors.veryLightGrayFormField,
            child: Padding(
              padding: EdgeInsets.all(12.r),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "true",
                  style: MainTextStyle.mediumTextStyle(fontSize: 12),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
