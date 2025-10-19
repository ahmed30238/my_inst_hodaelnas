import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row_shimmer.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';

class LectureDataContainersRowWidget extends StatelessWidget {
  final LectureCubit cubit;

  const LectureDataContainersRowWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return BlocBuilder<LectureCubit, LectureState>(
      builder: (context, state) {
        if (cubit.getSessionDetailsLoading) {
          return const LectureStatsShimmer();
        }
        var model = cubit.getSessionDetailsEntities?.data;
        return LectureStats(
          horizontalPadding: 0,
          stdName: model?.users?.first.userName ?? "",
          sessionDuration: "${model?.duration} ${lang.minutes}",
          studentImage:
              model?.users?.map((e) => e.userImage ?? "").toList() ?? [""],
          subscribedStudents: model?.users?.length.toString() ?? "0",
          state: model?.status?.key ?? "",
          statusLabel: model?.status?.label ?? "",
        );
      },
      bloc: cubit,
    );
  }
}
