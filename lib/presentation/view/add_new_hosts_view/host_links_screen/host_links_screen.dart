import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/adding_icon_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/component/custom_elevated_btn.dart';
import '../../../../domain/entities/get_pending_links_entity.dart';
import '../../../controller/hosts/hosts_cubit.dart';
import '../../../controller/hosts/hosts_state.dart';

class HostsLinksScreen extends StatefulWidget {
  const HostsLinksScreen({super.key});

  @override
  State<HostsLinksScreen> createState() => _HostsLinksScreenState();
}

class _HostsLinksScreenState extends State<HostsLinksScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _pendingScrollController;
  late ScrollController _activeScrollController;
  late ScrollController _inactiveScrollController;
  late HostsCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<HostsCubit>();
    _tabController = TabController(length: 3, vsync: this);
    _pendingScrollController = ScrollController();
    _activeScrollController = ScrollController();
    _inactiveScrollController = ScrollController();

    _setupScrollListeners();
    _loadInitialData();

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        _loadDataForTab(_tabController.index);
      }
    });
  }

  void _setupScrollListeners() {
    _pendingScrollController.addListener(() {
      if (_pendingScrollController.position.pixels >=
          _pendingScrollController.position.maxScrollExtent * 0.8) {
        cubit.getPendingList(status: 'pending', isLoadMore: true);
      }
    });

    _activeScrollController.addListener(() {
      if (_activeScrollController.position.pixels >=
          _activeScrollController.position.maxScrollExtent * 0.8) {
        cubit.getPendingList(status: 'active', isLoadMore: true);
      }
    });

    _inactiveScrollController.addListener(() {
      if (_inactiveScrollController.position.pixels >=
          _inactiveScrollController.position.maxScrollExtent * 0.8) {
        cubit.getPendingList(status: 'inactive', isLoadMore: true);
      }
    });
  }

  void _loadInitialData() {
    cubit.getPendingList(status: 'pending');
  }

  void _loadDataForTab(int index) {
    final status = ['pending', 'active', 'inactive'][index];
    cubit.getPendingList(status: status);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pendingScrollController.dispose();
    _activeScrollController.dispose();
    _inactiveScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      backgroundColor: MainColors.surface,
      appBar: CustomAppBar(
        onLeadinTap: () => back(context),
        customAction: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AddingIconContainer(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RoutePaths.addNewHosts,
                  arguments: cubit,
                );
              },
            ),
          ),
        ],
        leadingCustomWidth: 80.w,
        mainTitle: 'طلبات الروابط',
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(56.h),
          child: Container(
            decoration: BoxDecoration(
              color: MainColors.surface2,
              boxShadow: [
                BoxShadow(
                  color: MainColors.onSecondary.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: TabBar(
              isScrollable: false,
              physics: NeverScrollableScrollPhysics(),
              controller: _tabController,
              indicatorColor: MainColors.primary,
              indicatorWeight: 3.h,
              labelColor: MainColors.primary,
              unselectedLabelColor: MainColors.muted,
              labelStyle: MainTextStyle.boldTextStyle(
                fontSize: 14,
                plusJakartaSans: true,
              ),
              unselectedLabelStyle: MainTextStyle.mediumTextStyle(
                fontSize: 14,
                plusJakartaSans: true,
              ),
              tabs: const [
                Tab(text: 'Pending'),
                Tab(text: 'Active'),
                Tab(text: 'Inactive'),
              ],
            ),
          ),
        ),
        leadingText: lang.back,
      ),
      body: TabBarView(
        physics: NeverScrollableScrollPhysics(),
        controller: _tabController,
        children: [
          _buildLinksList('pending', _pendingScrollController),
          _buildLinksList('active', _activeScrollController),
          _buildLinksList('inactive', _inactiveScrollController),
        ],
      ),
    );
  }

  Widget _buildLinksList(String status, ScrollController scrollController) {
    return BlocBuilder<HostsCubit, HostsState>(
      builder: (context, state) {
        if (state is GetPendingLinksLoadingState &&
            cubit.getPendingLinksEntity == null) {
          return Center(
            child: CircularProgressIndicator(
              color: MainColors.primary,
              strokeWidth: 3.w,
            ),
          );
        }

        if (state is GetPendingLinksErrorState) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    size: 64.r,
                    color: MainColors.error,
                  ),
                  16.ph,
                  Text(
                    state.errorMessage,
                    style: MainTextStyle.regularTextStyle(
                      fontSize: 14,
                      color: MainColors.muted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  24.ph,
                  CustomElevatedButton(
                    text: 'إعادة المحاولة',
                    onPressed: () => cubit.getPendingList(status: status),
                    color: MainColors.primary,
                    textColor: MainColors.onPrimary,
                    radius: 12.r,
                    height: 44.h,
                    width: 160.w,
                    textSize: 14,
                  ),
                ],
              ),
            ),
          );
        }

        final links = cubit.getPendingLinksEntity?.data ?? [];

        if (links.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.link_off_rounded,
                  size: 80.r,
                  color: MainColors.muted.withValues(alpha: 0.3),
                ),
                16.ph,
                Text(
                  'لا توجد روابط $status',
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 16,
                    color: MainColors.muted,
                  ),
                ),
                8.ph,
                Text(
                  'اسحب للأسفل لتحديث القائمة',
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 12,
                    color: MainColors.muted.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            await cubit.getPendingList(status: status);
          },
          color: MainColors.primary,
          child: ListView.builder(
            controller: scrollController,
            padding: EdgeInsets.all(16.w),
            itemCount: links.length + (cubit.hasMoreLinks ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == links.length) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.h),
                    child: CircularProgressIndicator(
                      color: MainColors.primary,
                      strokeWidth: 3.w,
                    ),
                  ),
                );
              }

              final link = links[index];
              return _buildLinkCard(link, status);
            },
          ),
        );
      },
    );
  }

  Widget _buildLinkCard(GetPendingLinksDatumEntity link, String status) {
    Color statusColor;
    Color statusBgColor;
    IconData statusIcon;
    String statusText;

    switch (status) {
      case 'active':
        statusColor = MainColors.success;
        statusBgColor = MainColors.onSuccess;
        statusIcon = Icons.check_circle_rounded;
        statusText = 'نشط';
        break;
      case 'inactive':
        statusColor = MainColors.error;
        statusBgColor = MainColors.onError;
        statusIcon = Icons.cancel_rounded;
        statusText = 'غير نشط';
        break;
      default:
        statusColor = MainColors.warning;
        statusBgColor = MainColors.warning.withValues(alpha: 0.1);
        statusIcon = Icons.pending_rounded;
        statusText = 'قيد الانتظار';
    }

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: MainColors.surface2,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: MainColors.borderPrimary, width: 1.w),
        boxShadow: [
          BoxShadow(
            color: MainColors.onSecondary.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with status
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: statusBgColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
            child: Row(
              children: [
                Icon(statusIcon, color: statusColor, size: 20.r),
                8.pw,
                Text(
                  statusText,
                  style: MainTextStyle.boldTextStyle(
                    color: statusColor,
                    fontSize: 12,
                    plusJakartaSans: true,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  link.meetingTitle ?? 'لا يوجد عنوان',
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 18,
                    color: MainColors.onSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                16.ph,

                // Instructor Info Card
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: MainColors.primaryLight,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: MainColors.borderPrimary,
                      width: 1.w,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48.r,
                        height: 48.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: MainColors.primary.withValues(alpha: 0.1),
                          border: Border.all(
                            color: MainColors.primary.withValues(alpha: 0.2),
                            width: 2.w,
                          ),
                        ),
                        child: link.instructorImage != null
                            ? ClipOval(
                                child: Image.network(
                                  link.instructorImage!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      _buildAvatarText(link.instructorName),
                                ),
                              )
                            : _buildAvatarText(link.instructorName),
                      ),
                      12.pw,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              link.instructorName ?? 'غير معروف',
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 15,
                                color: MainColors.onSecondary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            2.ph,
                            Text(
                              'المعلم',
                              style: MainTextStyle.regularTextStyle(
                                fontSize: 11,
                                color: MainColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                12.ph,

                _buildInfoRow(
                  Icons.email_outlined,
                  link.instructorEmail ?? 'غير متوفر',
                ),
                8.ph,
                _buildInfoRow(
                  Icons.phone_outlined,
                  link.instructorPhone ?? 'غير متوفر',
                ),
                16.ph,

                // Meeting Link Card
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: MainColors.inputFill,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: MainColors.outline, width: 1.w),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.link_rounded,
                        color: MainColors.primary,
                        size: 20.r,
                      ),
                      10.pw,
                      Expanded(
                        child: Text(
                          link.link ?? 'لا يوجد رابط',
                          style: MainTextStyle.regularTextStyle(
                            fontSize: 12,
                            color: MainColors.muted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      8.pw,
                      InkWell(
                        onTap: () {
                          if (link.link != null) {
                            Clipboard.setData(ClipboardData(text: link.link!));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'تم نسخ الرابط',
                                  style: MainTextStyle.mediumTextStyle(
                                    fontSize: 13,
                                    color: Colors.white,
                                  ),
                                ),
                                backgroundColor: MainColors.success,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                        borderRadius: BorderRadius.circular(6.r),
                        child: Container(
                          padding: EdgeInsets.all(6.w),
                          decoration: BoxDecoration(
                            color: MainColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Icon(
                            Icons.copy_rounded,
                            size: 16.r,
                            color: MainColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                16.ph,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarText(String? name) {
    return Center(
      child: Text(
        name?.substring(0, 1).toUpperCase() ?? 'I',
        style: MainTextStyle.boldTextStyle(
          color: MainColors.primary,
          fontSize: 20,
          plusJakartaSans: true,
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18.r, color: MainColors.muted),
        10.pw,
        Expanded(
          child: Text(
            text,
            style: MainTextStyle.regularTextStyle(
              fontSize: 13,
              color: MainColors.muted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
