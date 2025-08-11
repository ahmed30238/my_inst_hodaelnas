import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_state.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item.dart';
import 'package:eazifly/presentation/view/chat/widgets/chat_item_shimmer.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChatsView extends StatefulWidget {
  const ChatsView({super.key});

  @override
  State<ChatsView> createState() => _ChatsViewState();
}

class _ChatsViewState extends State<ChatsView>
    with SingleTickerProviderStateMixin {
  late final ChatsCubit cubit;
  @override
  void initState() {
    cubit = ChatsCubit.get(context);
    cubit.initializeRecordVars();
    cubit.getMyStudents();
    cubit.initController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "الرسائل",
        leadingText: "مجتمعنا",
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: () => Navigator.pop(context),
        isCenterTitle: true,
        customAction: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: IconsContainer(
              iconWidget: SvgPicture.asset(
                fit: BoxFit.scaleDown,
                MyImages.addingSquare,
              ),
            ),
          ),
        ],
        leadingCustomWidth: 100.w,
      ),
      body: ListView(
        children: [
          16.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: const CustomTextFormField(
              hintText: "أكتب للبحث",
              prefixIconWidget: PrefixSearchFormField(),
              suffixIconWidget: SuffixMenuFormField(),
            ),
          ),
          16.ph,
          BlocBuilder<ChatsCubit, ChatsState>(
            builder: (BuildContext context, ChatsState state) {
              return CustomTabBar(
                controller: cubit.controller!,
                tabs: List.generate(
                  cubit.tabs.length,
                  (index) {
                    bool isSelected = index == cubit.controller?.index;
                    return Text(
                      cubit.tabs[index],
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 12,
                        color: isSelected
                            ? MainColors.primary
                            : MainColors.onSurfaceSecondary,
                      ),
                    );
                  },
                ),
              );
            },
          ),
          4.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => SizedBox(
              height: 600.h,
              child: TabBarView(
                controller: cubit.controller,
                children: [
                  BlocBuilder(
                    builder: (context, state) {
                      log("${cubit.studentsEntities?.data?.length ?? 0}");
                      return cubit.studentsEntities != null
                          ? ListView.separated(
                              physics: const BouncingScrollPhysics(),
                              itemCount:
                                  cubit.studentsEntities?.data?.length ?? 0,
                              separatorBuilder: (context, index) =>
                                  SeparatedWidget(
                                dividerColor: MainColors.surfaceVariant,
                                verticalPadding: 8.h,
                              ),
                              itemBuilder: (context, index) {
                                var user = cubit
                                    .studentsEntities?.data?[index].student;

                                return BlocSelector<HomePageCubit,
                                    HomePageState, bool>(
                                  selector: (state) => context
                                      .read<HomePageCubit>()
                                      .checkChatLoader,
                                  builder: (context, checkChatLoader) {
                                    return ChatItem(
                                      isFirstChat: true,
                                      lastMessageContent: "",
                                      profileAvatar: user?.image ?? "",
                                      name:
                                          "${user?.firstName} ${user?.lastName}",
                                      time: "",
                                      onTap: checkChatLoader
                                          ? () {}
                                          : () async {
                                              var homeCubit =
                                                  context.read<HomePageCubit>();
                                              await homeCubit.checkChat(
                                                receiverId:
                                                    user?.id.toString() ?? "",
                                              );

                                              cubit.fillCurrentStudent(index);
                                              log("current user is ${cubit.currentStudent?.name}");
                                              Future.delayed(
                                                const Duration(
                                                  milliseconds: 50,
                                                ),
                                                () {
                                                  Navigator.pushNamed(
                                                    arguments: {
                                                      "chatId": homeCubit
                                                              .checkChatEntity
                                                              ?.data
                                                              ?.id
                                                              .toString() ??
                                                          "",
                                                    },
                                                    context,
                                                    RoutePaths.dmViewPath,
                                                  );
                                                },
                                              );
                                            },
                                    );
                                  },
                                );
                              },
                            )
                          : const ChatItemShimmerList();
                    },
                    bloc: cubit,
                  ),
                  const Text("data"),
                  const Text("data"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
