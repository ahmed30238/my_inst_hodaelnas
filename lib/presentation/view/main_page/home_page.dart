import 'dart:convert';
import 'dart:developer';

import 'package:collection/collection.dart';
import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/config/app_config.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:eazifly/presentation/view/main_page/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_storage/get_storage.dart';
import 'package:lottie/lottie.dart';

import '../../../core/fire_base_helper/firebase_notifiction.dart';

LoginDataModel? loginData;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  // Future<void> handleScheduleNotification() async {
  //   try {
  //     var cubit = HomePageCubit.get(context);
  //     await NotificationService.instance.cancelAllSessionNotifications();
  //     log('🗑️ Cleared old notifications');
  //
  //     final sessionsToSchedule = cubit.allSessions
  //         .where(
  //           (s) =>
  //               s.sessionDatetime != null &&
  //               s.sessionDatetime!.isAfter(DateTime.now()),
  //         )
  //         .map((s) {
  //           String description = '';
  //           if (s.instructor != null) {
  //             description += 'المدرس: ${s.instructor}\n';
  //           }
  //           if (s.day != null) {
  //             description += 'اليوم: ${s.day}\n';
  //           }
  //           if (s.sessionTime != null && s.sessionTimeTo != null) {
  //             description += 'الوقت: ${s.sessionTime} - ${s.sessionTimeTo}';
  //           }
  //
  //           return {
  //             'id': s.id ?? 0,
  //             'start_time': s.sessionDatetime!,
  //             'title': s.programTitle ?? 'Session',
  //             'description': description.trim(),
  //           };
  //         })
  //         .toList();
  //
  //     if (sessionsToSchedule.isEmpty) {
  //       log('⚠️ No upcoming sessions to schedule');
  //       return;
  //     }
  //
  //     await NotificationService.instance.scheduleMultipleSessionNotifications(
  //       sessionsToSchedule,
  //     );
  //
  //     log('✅ Scheduled ${sessionsToSchedule.length} session notifications');
  //
  //     if (sessionsToSchedule.isNotEmpty) {
  //       final first = sessionsToSchedule.first;
  //       log('First scheduled: ${first['title']} at ${first['start_time']}');
  //     }
  //   } catch (e) {
  //     log('❌ Error scheduling notifications: $e');
  //   }
  // }

  bool isInitializedPendingNotification = false;
  late final HomePageCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = HomePageCubit.get(context);
    loginData = LoginDataModel.fromJson(
      jsonDecode(GetStorage().read(StorageEnum.loginModel.name)),
    );
    cubit.getSessions().then((value) async {
      if (!isInitializedPendingNotification) {
        // await handleScheduleNotification();
        isInitializedPendingNotification = true;
      }

      final pending = await NotificationService.instance
          .getPendingNotifications();
      log('📋 Total pending notifications: ${pending.length}');
    });

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      HomePageCubit.get(context).loadMoreSessions();
    }
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    var cubit = HomePageCubit.get(context);
    return Column(
      children: [
        if (!AppConfig.instance.isProduction)
          Text("user id is ${loginData?.id}"),
        16.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomTextFormField(
            hintText: lang.searchHint,
            prefixIconWidget: PrefixSearchFormField(),
          ),
        ),

        // 16.ph,
        16.ph,
        BlocBuilder<HomePageCubit, HomePageState>(
          builder: (context, state) {
            final sessionId =
                cubit.getMySessionsEntities?.data
                    ?.firstWhereOrNull(
                      (element) =>
                          element.status?.key ==
                              LectureStatesEnum.started.requestValue ||
                          element.status?.key ==
                              LectureStatesEnum.pending.requestValue,
                    )
                    ?.id ??
                -1;

            log("next session id is $sessionId");
            log("next session id is $sessionId");
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                4,
                (index) => InkWell(
                  onTap: () {
                    if (index == 0 && sessionId == -1) {
                      delightfulToast(
                        message: "ليس لديك محاضرات اليوم",
                        context: context,
                      );
                      return;
                    }
                    Navigator.pushNamed(
                      arguments: index == 0 ? sessionId : null,
                      context,
                      index == 0
                          ? RoutePaths.lectureView
                          : index == 1
                          ? RoutePaths.studentPath
                          : index == 2
                          ? RoutePaths.programsViewPath
                          : RoutePaths.statisticsPath,
                    );
                  },
                  child: Column(
                    children: [
                      IconsContainer(
                        width: 48.w,
                        height: 48.h,
                        iconWidget: SvgPicture.asset(
                          iconsList[index],
                          fit: BoxFit.scaleDown,
                          colorFilter: index != 0
                              ? ColorFilter.mode(
                                  MainColors.primary,
                                  BlendMode.srcIn,
                                )
                              : null,
                        ),
                      ),
                      8.ph,
                      Text(
                        textList(context)[index],
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: MainColors.onPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        36.ph,
        Expanded(
          child: BlocConsumer<HomePageCubit, HomePageState>(
            listener: (context, state) {
              if (state is GetSessionsLoadMoreErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMessage),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            builder: (context, state) {
              return RefreshIndicator(
                onRefresh: () async {
                  cubit.refreshSessions();
                },
                child: ListView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            lang.lectureSchedule,
                            style: MainTextStyle.boldTextStyle(fontSize: 14),
                          ),
                          Text(
                            lang.viewAll,
                            style: MainTextStyle.boldTextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    12.ph,
                    _buildSessionsList(state, cubit, lang),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSessionsList(
    HomePageState state,
    HomePageCubit cubit,
    dynamic lang,
  ) {
    if (state is GetSessionsLoadingState) {
      return const LectureTimeTableShimmer();
    }

    if (state is GetSessionsSuccessState || state is GetSessionsLoadMoreState) {
      final sessionsData = cubit.getMySessionsEntities;

      if (sessionsData?.data?.isEmpty ?? true) {
        return Lottie.asset(CustomAnimation.noData);
      }
      return Column(
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => LectureTimeTableContainer(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RoutePaths.lectureView,
                  arguments: sessionsData?.data?[index].id ?? -1,
                );
              },
              model: sessionsData?.data![index],
            ),
            separatorBuilder: (context, index) => 10.ph,
            itemCount: sessionsData?.data?.length ?? 0,
          ),

          if (state is GetSessionsLoadMoreState)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20.w,
                    height: 20.h,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  ),
                  8.pw,
                  Text(
                    lang.loadingMore,
                    style: MainTextStyle.regularTextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),

          if (cubit.hasMoreData && state is! GetSessionsLoadMoreState)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextButton(
                onPressed: () => cubit.loadMoreSessions(),
                child: Text(
                  lang.loadMore,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
            ),

          10.ph,
        ],
      );
    }

    if (state is GetSessionsErrorState) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              state.errorMessage,
              textAlign: TextAlign.center,
              style: MainTextStyle.regularTextStyle(fontSize: 14),
            ),
            16.ph,
            ElevatedButton(
              onPressed: () => cubit.refreshSessions(),
              child: Text(
                lang.tryAgain,
                style: MainTextStyle.boldTextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      );
    }

    return const SizedBox();
  }
}

/*
تغيير اللغة
  BlocBuilder<AppLanguageCubit, ApplanuageState>(
          bui
          |';p der: (context, state) {

          .++          -99*
            return GestureDetector(
              child: Text(lang.language), // استخدام النص من الترجمة
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) =>
                      BlocBuilder<AppLanguageCubit, ApplanuageState>(
                        builder: (context, state) {
                          var appLangCubit = context.read<AppLanguageCubit>();
                          if (state is! AppLanguageCurrentState) {
                            return const SizedBox();
                          }
                          return AlertDialog(
                            content: Container(
                              clipBehavior: Clip.antiAliasWithSaveLayer,
                              height: 130.h,
                              width: 150.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        appLangCubit.storeLanguage(
                                            languageCode: 'ar');
                                        Navigator.pop(context);
                                      },
                                      child: IgnorePointer(
                                        child: Row(
                                          children: [
                                            Checkbox(
                                              autofocus: true,
                                              splashRadius: 20,
                                              tristate: true,
                                              shape: const CircleBorder(
                                                  side: BorderSide(width: 2)),
                                              value: context.isArabicLanguage,
                                              activeColor: MainColors.primary,
                                              onChanged: (value) {},
                                            ),
                                            Text(
                                              lang.arabic, // استخدام النص من الترجمة
                                              style:
                                              MainTextStyle.boldTextStyle(
                                                  fontSize: 20,
                                                  color:
                                                  MainColors.primary),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  // const HorizontalDivider(),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        appLangCubit.storeLanguage(
                                            languageCode: 'en');
                                        Navigator.pop(context);
                                      },
                                      child: IgnorePointer(
                                        child: Row(
                                          children: [
                                            Checkbox(
                                              tristate: true,
                                              shape: const CircleBorder(
                                                  eccentricity: 0),
                                              value: !context.isArabicLanguage,
                                              onChanged: (value) {},
                                            ),
                                            Text(
                                              lang.english, // استخدام النص من الترجمة
                                              style:
                                              MainTextStyle.boldTextStyle(
                                                  fontSize: 20,
                                                  color:
                                                  MainColors.primary),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                );
              },
            );
          },
        ),
*/
