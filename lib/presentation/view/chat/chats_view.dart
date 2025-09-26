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
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {

  late final ChatsCubit cubit;

  // مخزن مؤقت للـ widgets المعاد بناؤها
  Widget? _cachedSearchField;
  List<Widget>? _cachedAppBarActions;

  @override
  bool get wantKeepAlive => true; // الاحتفاظ بحالة الصفحة

  @override
  void initState() {
    super.initState();
    cubit = ChatsCubit.get(context);
    cubit.initializeRecordVars();
    cubit.getMyStudents();
    cubit.initController(this);

    // بناء الـ widgets الثابتة مرة واحدة
    _buildCachedWidgets();
  }

  void _buildCachedWidgets() {
    // بناء حقل البحث مرة واحدة
    _cachedSearchField = Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: const CustomTextFormField(
        hintText: "أكتب للبحث",
        prefixIconWidget: PrefixSearchFormField(),
        suffixIconWidget: SuffixMenuFormField(),
      ),
    );

    // بناء إجراءات الـ AppBar مرة واحدة
    _cachedAppBarActions = [
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: IconsContainer(
          iconWidget: SvgPicture.asset(
            fit: BoxFit.scaleDown,
            MyImages.addingSquare,
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // مطلوب لـ AutomaticKeepAliveClientMixin

    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "الرسائل",
        leadingText: "مجتمعنا",
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: () => Navigator.pop(context),
        isCenterTitle: true,
        customAction: _cachedAppBarActions!,
        leadingCustomWidth: 100.w,
      ),
      body: CustomScrollView(
        // تحسين الأداء للقوائم الطويلة
        cacheExtent: 500.0,
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),
          SliverToBoxAdapter(child: _cachedSearchField!),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),
          SliverToBoxAdapter(child: _buildOptimizedTabBar()),
          SliverToBoxAdapter(child: SizedBox(height: 4.h)),
          _buildTabBarView(),
        ],
      ),
    );
  }

  Widget _buildOptimizedTabBar() {
    return BlocBuilder<ChatsCubit, ChatsState>(
      buildWhen: (previous, current) {
        // إعادة البناء فقط عند تغيير التبويب
        return current is ChangeTapbarState ||
            (previous is! ChatsInitial && current is ChatsInitial);
      },
      builder: (BuildContext context, ChatsState state) {
        return CustomTabBar(
          controller: cubit.controller!,
          tabs: _buildTabsList(),
        );
      },
    );
  }

  List<Widget> _buildTabsList() {
    return List.generate(
      cubit.tabs.length,
          (index) => _TabWidget(
        text: cubit.tabs[index],
        isSelected: index == cubit.controller?.index,
      ),
    );
  }

  Widget _buildTabBarView() {
    return SliverToBoxAdapter(
      child: BlocBuilder<ChatsCubit, ChatsState>(
        bloc: cubit,
        buildWhen: (previous, current) {
          // إعادة البناء فقط عند تغيير البيانات المهمة
          return current is GetMyStudentsLoadingState ||
              current is GetMyStudentsSuccessState ||
              current is GetMyStudentsErrorState ||
              current is ChangeTapbarState;
        },
        builder: (context, state) => SizedBox(
          height: 600.h,
          child: TabBarView(
            controller: cubit.controller,
            children: [
              _buildStudentsTab(),
              const _ComingSoonTab(),
              const _ComingSoonTab(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudentsTab() {
    return BlocBuilder<ChatsCubit, ChatsState>(
      bloc: cubit,
      buildWhen: (previous, current) {
        // إعادة البناء فقط عند تغيير حالة الطلاب
        return current is GetMyStudentsLoadingState ||
            current is GetMyStudentsSuccessState ||
            current is GetMyStudentsErrorState;
      },
      builder: (context, chatsState) {
        if (chatsState is GetMyStudentsLoadingState || cubit.studentsEntities == null) {
          return const ChatItemShimmerList();
        }

        if (chatsState is GetMyStudentsErrorState) {
          return _buildErrorWidget(chatsState.errorMessage, () => cubit.getMyStudents());
        }

        final students = cubit.studentsEntities?.data ?? [];

        if (students.isEmpty) {
          return const _EmptyStateWidget();
        }

        return RefreshIndicator(
          onRefresh: () async {
            await cubit.getMyStudents();
          },
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            // تحسين الأداء للقوائم الطويلة
            cacheExtent: 500.0,
            itemCount: students.length,
            separatorBuilder: (context, index) => const _SeparatorWidget(),
            itemBuilder: (context, index) {
              final user = students[index].student;
              return _OptimizedChatItem(
                key: ValueKey('chat_item_${user?.id ?? index}'),
                user: user,
                index: index,
                cubit: cubit,
                onTap: _handleChatTap,
                isCurrentStudentAtIndex: _isCurrentStudentAtIndex,
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _handleChatTap(dynamic user, int index) async {
    if (user?.id == null) return;

    try {
      cubit.fillCurrentStudent(index);
      final homeCubit = context.read<HomePageCubit>();

      await homeCubit.checkChat(receiverId: user.id.toString());

      if (homeCubit.checkChatEntity?.data?.id != null) {
        cubit.fillCurrentStudent(index);
        log("current user is ${cubit.currentStudent?.name}");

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
      cubit.fillCurrentStudent(-1);
    }
  }

  Widget _buildErrorWidget(String message, VoidCallback onRetry) {
    return _ErrorWidget(message: message, onRetry: onRetry);
  }

  bool _isCurrentStudentAtIndex(int index) {
    try {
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

  @override
  void dispose() {
    // تنظيف الموارد
    _cachedSearchField = null;
    _cachedAppBarActions = null;
    super.dispose();
  }
}

// Widget منفصل للتبويبات لتحسين الأداء
class _TabWidget extends StatelessWidget {
  final String text;
  final bool isSelected;

  const _TabWidget({
    required this.text,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: MainTextStyle.boldTextStyle(
        fontSize: 12,
        color: isSelected
            ? MainColors.primary
            : MainColors.onSurfaceSecondary,
      ),
    );
  }
}

// Widget منفصل للعناصر الفارغة
class _ComingSoonTab extends StatelessWidget {
  const _ComingSoonTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "قريباً",
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}

// Widget منفصل للحالة الفارغة
class _EmptyStateWidget extends StatelessWidget {
  const _EmptyStateWidget();

  @override
  Widget build(BuildContext context) {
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
}

// Widget منفصل للأخطاء
class _ErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorWidget({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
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
}

// Widget منفصل للفاصل
class _SeparatorWidget extends StatelessWidget {
  const _SeparatorWidget();

  @override
  Widget build(BuildContext context) {
    return SeparatedWidget(
      dividerColor: MainColors.surfaceVariant,
      verticalPadding: 8.h,
    );
  }
}

// Widget محسن لعنصر المحادثة
class _OptimizedChatItem extends StatelessWidget {
  final dynamic user;
  final int index;
  final ChatsCubit cubit;
  final Function(dynamic user, int index) onTap;
  final bool Function(int index) isCurrentStudentAtIndex;

  const _OptimizedChatItem({
    super.key,
    required this.user,
    required this.index,
    required this.cubit,
    required this.onTap,
    required this.isCurrentStudentAtIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomePageCubit, HomePageState>(
      buildWhen: (previous, current) {
        // إعادة البناء فقط عند تغيير حالة التحميل
        return current is CheckChatLoadingState ||
            current is CheckChatSuccessState ||
            current is CheckChatErrorState;
      },
      builder: (context, homeState) {
        final isCheckingChat = context.read<HomePageCubit>().checkChatLoader;
        final isCurrentItem = isCurrentStudentAtIndex(index);

        return Stack(
          children: [
            ChatItem(
              isFirstChat: true,
              lastMessageContent: "",
              profileAvatar: user?.image ?? "",
              name: "${user?.firstName ?? ''} ${user?.lastName ?? ''}",
              time: "",
              onTap: isCheckingChat ? () {} : () => onTap(user, index),
            ),
            if (isCheckingChat && isCurrentItem)
              Positioned.fill(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.1),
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
}