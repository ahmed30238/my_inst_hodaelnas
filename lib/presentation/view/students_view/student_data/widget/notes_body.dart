import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotesBodyWidget extends StatelessWidget {
  const NotesBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = StudentsCubit.get(context);
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) => ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          for (var i = 0;
              i < cubit.getUserFeedbackEntities!.data!.length;
              i++) {
            cubit.isReadNote.add(false);
          }
          return NotesItem(
            index: index,
            model: cubit.getUserFeedbackEntities!,
            onTap: () async{
            //  await cubit.openSlidable();
              cubit.changeIsReadNote(index);
            },
            id: index,
            isRead: cubit.isReadNote[index],
          );
        },
        separatorBuilder: (context, index) => const SeparatedWidget(),
        itemCount: cubit.getUserFeedbackEntities!.data?.length ?? 0,
      ),
    );
  }
}
