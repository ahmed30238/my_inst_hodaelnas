import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/times_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureDetailsContainerDownSide extends StatelessWidget {
  final bool? isNextLect;
  final ShowUserProfileEntities model;
  final int index;
  // GetProgramsModel program;
  const LectureDetailsContainerDownSide({
    super.key,
    this.isNextLect = false,
    required this.model,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudentsCubit, StudentsState>(
      builder: (context, state) {
        var program = model.data?.program;
        return SizedBox(
          child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TimesItem(
                  centerItemPadding: 16.w,
                  icon: iconTextList[0].icon,
                  text:
                      "${model.data?.program?.sessions?[index].sessionDatetime?.year}-${model.data?.program?.sessions?[index].sessionDatetime?.month}-${model.data?.program?.sessions?[index].sessionDatetime?.day}",
                ),
                TimesItem(
                  centerItemPadding: 16.w,
                  icon: iconTextList[1].icon,
                  text: model.data?.program?.sessions?[index].sessionTime
                          ?.substring(0, 5) ??
                      "",
                ),
                TimesItem(
                  centerItemPadding: 16.w,
                  icon: iconTextList[2].icon,
                  text: "${program?.duration} دقيقة",
                )
              ]
              // List.generate(
              //   iconTextList.length,
              //   (index) {
              //     return TimesItem(
              //     centerItemPadding: 16.w,
              //     icon: iconTextList[index].icon,
              //     text: index == 0
              //         ? !isNextLect!
              //             ? iconTextList[index].text
              //             : "10-12-2024"
              //         : iconTextList[index].text,
              //   );
              //   },
              // ),
              ),
        );
      },
    );
  }
}
