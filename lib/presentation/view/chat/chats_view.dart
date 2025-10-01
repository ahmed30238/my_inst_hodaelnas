import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/view/chat/widgets/optimized_tab_bar.dart';
import 'package:eazifly/presentation/view/chat/widgets/tab_bar_view.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:flutter/material.dart';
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

    _buildCachedWidgets();
  }

  void _buildCachedWidgets() {
    _cachedSearchField = Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: const CustomTextFormField(
        hintText: "أكتب للبحث",
        prefixIconWidget: PrefixSearchFormField(),
        suffixIconWidget: SuffixMenuFormField(),
      ),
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
          SliverToBoxAdapter(child: 16.ph),
          SliverToBoxAdapter(child: _cachedSearchField!),
          SliverToBoxAdapter(child: 16.ph),
          SliverToBoxAdapter(child: buildOptimizedTabBar(cubit)),
          SliverToBoxAdapter(child: 4.ph),
          buildTabBarView(cubit),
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
