import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';

class NotesBodyWidget extends StatelessWidget {
  const NotesBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    bool isRead = true;
    var cubit = StudentsCubit.get(context);
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return NotesItem(
          index: index,
          model: cubit.getUserFeedbackEntities!,
          onTap: () {
            // setState(() {
            isRead = !isRead;
            // });
          },
          id: index,
          isRead: isRead,
        );
      },
      separatorBuilder: (context, index) => const SeparatedWidget(),
      itemCount: cubit.getUserFeedbackEntities!.data?.length ?? 0,
    );
  }
}
