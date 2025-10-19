import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/search_system/searchable_interface.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/view/chat/widgets/optimized_tab_bar.dart';
import 'package:eazifly/presentation/view/chat/widgets/tab_bar_view.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/enums/search_by_enum.dart';
import '../../controller/students/students_cubit.dart';
import '../../controller/students/students_state.dart';

class ChatsView extends StatefulWidget {
  const ChatsView({super.key});

  @override
  State<ChatsView> createState() => _ChatsViewState();
}

class _ChatsViewState extends State<ChatsView>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late final ChatsCubit cubit;
  late final StudentsCubit studentCubit;

  Widget? _cachedSearchField;
  List<Widget>? _cachedAppBarActions;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    cubit = ChatsCubit.get(context);
    studentCubit = context.read<StudentsCubit>();
    cubit.initializeRecordVars();
    studentCubit.getMyStudents(context: context);
    cubit.initController(this);
    cubit.studentScrollController.addListener(_scrollListener);

    _buildCachedWidgets();
  }

  void _scrollListener() {
    if (cubit.studentScrollController.position.pixels >=
        cubit.studentScrollController.position.maxScrollExtent * 0.8) {
      studentCubit.loadMoreStudents(context: context);
    }
  }

  void _buildCachedWidgets() {
    _cachedSearchField = BlocBuilder<StudentsCubit, StudentsState>(
      builder: (context, state) {
        var lang = context.loc!;
        return Padding(
          padding: EdgeInsets.only(top: 15.h),
          child: CustomTextFormField(
            controller: studentCubit.searchController,
            hintText:
                studentCubit.studentSearchType == SearchByEnum.name.requestValue
                ? lang.searchHint
                : 'ابحث برقم التليفون',
            prefixIconWidget: const PrefixSearchFormField(),
            suffixIconWidget: SuffixMenuFormField(
              onTap: () {
                context.showSearchMenu<StudentsCubit>();
              },
            ),
            onChanged: (value) {
              if (studentCubit.studentsEntities == null) return;
              if (value.length >= 3) {
                if (studentCubit.studentSearchType ==
                    SearchByEnum.name.requestValue) {
                  studentCubit.getMyStudents(context: context, name: value);
                } else {
                  studentCubit.getMyStudents(context: context, phone: value);
                }
              } else if (value.isEmpty) {
                studentCubit.getMyStudents(context: context);
              }
            },
          ),
        );
      },
    );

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
    super.build(context);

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
        cacheExtent: 500.0,
        slivers: [
          SliverToBoxAdapter(child: 16.ph),
          SliverToBoxAdapter(child: _cachedSearchField!),
          SliverToBoxAdapter(child: 16.ph),
          SliverToBoxAdapter(child: buildOptimizedTabBar(cubit)),
          SliverToBoxAdapter(child: 4.ph),
          buildTabBarView(cubit, studentCubit),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _cachedSearchField = null;
    _cachedAppBarActions = null;
    super.dispose();
  }
}
