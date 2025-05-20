import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OurCommunity extends StatefulWidget {
  const OurCommunity({super.key});

  @override
  State<OurCommunity> createState() => _OurCommunityState();
}

class _OurCommunityState extends State<OurCommunity> {
  @override
  void initState() {
    ChatsCubit.get(context).getMyStudents();
    ChatsCubit.get(context).getOldChats();
    ChatsCubit.get(context).initializeRecordVars();
    // ChatsCubit.get(context).initController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ChatsCubit cubit = ChatsCubit.get(context);

    return Scaffold(
      body: Column(
        children: [
          40.ph,
          Expanded(
            child: BlocBuilder(
              builder: (context, state) => cubit.studentsEntities != null
                  ? ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: cubit.studentsEntities?.data?.length ?? 0,
                      separatorBuilder: (context, index) => SeparatedWidget(
                        dividerColor: MainColors.lightGray,
                        verticalPadding: 8.h,
                      ),
                      itemBuilder: (context, index) {
                        var user = cubit.studentsEntities?.data?[index].student;
                        var oldChat = cubit.getOldChatsEntities?.data?[index];
                        return ChatItem(
                          lastMessageContent:
                              oldChat?.latestMessage?.message ?? "",
                          profileAvatar: user?.image ?? "",
                          name: "${user?.firstName} ${user?.lastName}",
                          time: oldChat?.createdAt
                                  ?.toIso8601String()
                                  .substring(0, 10) ??
                              "",
                          onTap: () {
                            cubit.fillCurrentStudent(index);
                            int studentId = cubit.studentsEntities?.data?[index]
                                    .student?.id ??
                                0;
                            Navigator.pushNamed(
                              arguments: {
                                "studentId": studentId,
                                "cubit": cubit
                              },
                              context,
                              RoutePaths.dmViewPath,
                            );
                          },
                        );
                      },
                    )
                  : const ChatItemShimmerList(),
              bloc: cubit,
            ),
          ),
        ],
      ),
    );
  }
}
