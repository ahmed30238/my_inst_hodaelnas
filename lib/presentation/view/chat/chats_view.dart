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
          BlocBuilder<ChatsCubit, ChatsState>(
            bloc: cubit,
            builder: (context, state) => SizedBox(
              height: 600.h,
              child: TabBarView(
                controller: cubit.controller,
                children: [
                  // Students Tab
                  _buildStudentsTab(),
                  // Other tabs
                  const Center(
                    child: Text(
                      "قريباً",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  const Center(
                    child: Text(
                      "قريباً",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentsTab() {
    return BlocBuilder<ChatsCubit, ChatsState>(
      bloc: cubit,
      builder: (context, chatsState) {
        // Handle different loading states for students list
        if (chatsState is GetMyStudentsLoadingState || cubit.studentsEntities == null) {
          return const ChatItemShimmerList();
        }

        if (chatsState is GetMyStudentsErrorState) {
          return _buildErrorWidget(chatsState.errorMessage, () => cubit.getMyStudents());
        }

        final students = cubit.studentsEntities?.data ?? [];

        if (students.isEmpty) {
          return _buildEmptyStateWidget();
        }

        return RefreshIndicator(
          onRefresh: () async {
            await cubit.getMyStudents();
          },
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            itemCount: students.length,
            separatorBuilder: (context, index) => SeparatedWidget(
              dividerColor: MainColors.surfaceVariant,
              verticalPadding: 8.h,
            ),
            itemBuilder: (context, index) {
              final user = students[index].student;
              return _buildChatItem(user, index);
            },
          ),
        );
      },
    );
  }

  Widget _buildChatItem(dynamic user, int index) {
    return BlocBuilder<HomePageCubit, HomePageState>(
      builder: (context, homeState) {
        final isCheckingChat = context.read<HomePageCubit>().checkChatLoader;

        return Stack(
          children: [
            ChatItem(
              isFirstChat: true,
              lastMessageContent: "",
              profileAvatar: user?.image ?? "",
              name: "${user?.firstName ?? ''} ${user?.lastName ?? ''}",
              time: "",
              onTap: isCheckingChat ? (){} : () => _handleChatTap(user, index),
            ),
            // Show loading indicator on specific item being processed
            if (isCheckingChat && _isCurrentStudentAtIndex(index))
              Positioned.fill(
                child: Container(
                  color: Colors.black.withOpacity(0.1),
                  child: const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _handleChatTap(dynamic user, int index) async {
    if (user?.id == null) return;

    try {
      // Set current selected index for loading indicator
      cubit.fillCurrentStudent(index);

      final homeCubit = context.read<HomePageCubit>();

      // Show loading state
      await homeCubit.checkChat(receiverId: user.id.toString());

      // Handle successful response
      if (homeCubit.checkChatEntity?.data?.id != null) {
        cubit.fillCurrentStudent(index);
        log("current user is ${cubit.currentStudent?.name}");

        // Small delay to ensure state is updated
        await Future.delayed(const Duration(milliseconds: 50));

        if (mounted) {
          Navigator.pushNamed(
            context,
            RoutePaths.dmViewPath,
            arguments: {
              "chatId": homeCubit.checkChatEntity!.data!.id.toString(),
            },
          );
        }
      } else {
        _showErrorSnackBar("فشل في إنشاء المحادثة");
      }
    } catch (e) {
      log("Error in chat tap: $e");
      _showErrorSnackBar("حدث خطأ أثناء فتح المحادثة");
    } finally {
      // Reset selected index
      cubit.fillCurrentStudent(-1);
    }
  }

  Widget _buildErrorWidget(String message, VoidCallback onRetry) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: MainColors.error,
          ),
          16.ph,
          Text(
            message,
            textAlign: TextAlign.center,
            style: MainTextStyle.regularTextStyle(
              fontSize: 16,
              color: MainColors.error,
            ),
          ),
          16.ph,
          ElevatedButton(
            onPressed: onRetry,
            child: const Text("إعادة المحاولة"),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyStateWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_outlined,
            size: 64,
            color: MainColors.onSurfaceSecondary,
          ),
          16.ph,
          Text(
            "لا توجد محادثات حالياً",
            textAlign: TextAlign.center,
            style: MainTextStyle.regularTextStyle(
              fontSize: 16,
              color: MainColors.onSurfaceSecondary,
            ),
          ),

        ],
      ),
    );
  }

  bool _isCurrentStudentAtIndex(int index) {
    try {
      // Check if current student exists and matches the student at current index
      if (cubit.currentStudent?.id == null ||
          cubit.studentsEntities?.data == null ||
          index >= cubit.studentsEntities!.data!.length) {
        return false;
      }

      final studentAtIndex = cubit.studentsEntities!.data![index].student;
      return studentAtIndex?.id?.toString() == cubit.currentStudent?.id?.toString();
    } catch (e) {
      log("Error checking current student at index: $e");
      return false;
    }
  }

  void _showErrorSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: MainColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}