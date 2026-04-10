import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/activities_model/search/search_activity_and_folders_model.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/view/lecture/activities/folders_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivitySearchView extends StatefulWidget {
  const ActivitySearchView({super.key});

  @override
  State<ActivitySearchView> createState() => _ActivitySearchViewState();
}

class _ActivitySearchViewState extends State<ActivitySearchView> {
  late final LectureCubit lectureCubit;
  final TextEditingController searchController = TextEditingController();

  // تخزين حالة الـ loading والـ assigned لكل activity بـ id منفصل
  final Map<String, bool> _loadingActivities = {};
  final Map<String, bool> _assignedActivities = {};

  @override
  void initState() {
    super.initState();
    lectureCubit = LectureCubit.get(context);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    if (query.length >= 3) {
      lectureCubit.searchActivityAndFolders(search: query);
    }
  }

  void _navigateToActivity(
    String activityType,
    int activityId,
    String name,
  ) async {
    switch (activityType) {
      case "word_wall":
        await lectureCubit.getWordWallById(
          activityId: activityId,
          context: context,
        );
        Navigator.pushNamed(context, RoutePaths.wordWallPath, arguments: name);
        break;
      case "media":
        Navigator.pushNamed(
          context,
          RoutePaths.activitiesMediaPath,
          arguments: activityId,
        );
        break;
      case "flash_card":
        Navigator.pushNamed(
          context,
          RoutePaths.flashCardPath,
          arguments: activityId,
        );
        break;
      case "file":
        Navigator.pushNamed(context, RoutePaths.filePath);
        break;
      default:
    }
  }

  Future<void> _onAddActivityTap(String activityId) async {
    // لو النشاط اتضاف قبل كده أو لسه بيتحمل، متعملش حاجة
    if (_assignedActivities[activityId] == true ||
        _loadingActivities[activityId] == true)
      return;

    setState(() {
      _loadingActivities[activityId] = true;
    });

    await lectureCubit.assignUserToActivity(
      activityId: int.tryParse(activityId) ?? 0,
    );

    if (mounted) {
      final isSuccess = lectureCubit.state is AssignUserToActivitySuccessState;

      setState(() {
        _loadingActivities[activityId] = false;
        if (isSuccess) {
          _assignedActivities[activityId] = true;
        }
      });
    }
  }

  IconData _getActivityIcon(String activityType) {
    switch (activityType) {
      case "word_wall":
        return Icons.grid_on;
      case "flash_card":
        return Icons.style;
      case "file":
        return Icons.insert_drive_file;
      case "media":
        return Icons.play_circle_outline;
      default:
        return Icons.insert_drive_file;
    }
  }

  String _getActivityTypeName(String activityType) {
    switch (activityType) {
      case "word_wall":
        return "جدار الكلمات";
      case "flash_card":
        return "بطاقات تعليمية";
      case "file":
        return "ملف";
      case "media":
        return "وسائط";
      default:
        return activityType;
    }
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        isCenterTitle: true,
        mainTitle: 'البحث في الأنشطة',
        leadingText: lang.back,
        onLeadinTap: () => back(context),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: EdgeInsets.all(16.w),
            color: Colors.white,
            child: CustomTextFormField(
              hintText: "ابحث في الأنشطة والمجلدات...",
              controller: searchController,
              onChanged: _onSearch,
              prefixIconWidget: const Icon(Icons.search),
              suffixIconWidget: searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        searchController.clear();
                        setState(() {});
                      },
                    )
                  : null,
            ),
          ),

          Expanded(
            child: BlocBuilder<LectureCubit, LectureState>(
              builder: (context, state) {
                if (state is SearchActivityAndFoldersLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is SearchActivityAndFoldersErrorState) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 60,
                          color: Colors.red[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          state.error,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final searchData =
                    lectureCubit.searchActivityAndFoldersEntity?.data;

                if (state is SearchActivityAndFoldersSuccessState) {
                  final hasResults =
                      (searchData?.folders?.isNotEmpty ?? false) ||
                      (searchData?.activities?.isNotEmpty ?? false);

                  if (!hasResults) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 80,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'لا توجد نتائج',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'حاول البحث بكلمات مختلفة',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Results Summary
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                          color: Colors.grey[50],
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                'وجدت ${searchData?.totalFolders ?? 0} مجلد و ${searchData?.totalActivities ?? 0} نشاط',
                                style: MainTextStyle.regularTextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Folders Section
                        if (searchData?.folders?.isNotEmpty ?? false) ...[
                          _buildSectionHeader(
                            'المجلدات (${searchData?.totalFolders ?? 0})',
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: searchData?.folders!.length,
                            itemBuilder: (context, index) {
                              final SearchActivityAndFoldersFolderModel folder =
                                  searchData!.folders![index];
                              return _buildFolderItem(folder);
                            },
                          ),
                        ],

                        // Activities Section
                        if (searchData?.activities?.isNotEmpty ?? false) ...[
                          _buildSectionHeader(
                            'الأنشطة (${searchData?.totalActivities ?? 0})',
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: searchData?.activities!.length,
                            itemBuilder: (context, index) {
                              final SearchActivityAndFoldersActivityModel
                              activity =
                                  searchData!.activities![index]
                                      as SearchActivityAndFoldersActivityModel;
                              return _buildActivityItem(activity);
                            },
                          ),
                        ],

                        SizedBox(height: 20.h),
                      ],
                    ),
                  );
                }

                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search, size: 80, color: Colors.grey[300]),
                      const SizedBox(height: 16),
                      Text(
                        'ابحث عن الأنشطة والمجلدات',
                        style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Text(
        title,
        style: MainTextStyle.boldTextStyle(
          fontSize: 16,
          color: Colors.blue[700],
        ),
      ),
    );
  }

  void _navigateToFolder(SearchActivityAndFoldersFolderModel folder) {
    final FileItem folderItem = FileItem(
      id: (folder.id ?? 0).toString(),
      name: folder.name ?? 'مجلد',
      isFolder: true,
      modifiedDate: DateTime.now(),
      children: _buildChildrenFromFolder(folder),
    );

    Navigator.pop(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      lectureCubit.navigateToFolder(folderItem);
    });
  }

  List<FileItem>? _buildChildrenFromFolder(
    SearchActivityAndFoldersFolderModel folder,
  ) {
    final List<FileItem> children = [];

    if (folder.children != null) {
      for (final SearchActivityAndFoldersChildModel child in folder.children!) {
        children.add(
          FileItem(
            id: (child.id ?? 0).toString(),
            name: child.name ?? 'مجلد',
            isFolder: true,
            modifiedDate: DateTime.now(),
            children: null,
          ),
        );
      }
    }

    if (folder.activities != null) {
      for (final SearchActivityAndFoldersActivityModel activity
          in folder.activities!) {
        final String activityName = _extractActivityName(activity);
        children.add(
          FileItem(
            id: (activity.id ?? 0).toString(),
            name:
                "$activityName (${lectureCubit.getActivityTypeLabel(activity.activityType)})",
            isFolder: false,
            modifiedDate: DateTime.now(),
            fileIcon: lectureCubit.getActivityIcon(activity.activityType),
            activityType: activity.activityType,
          ),
        );
      }
    }

    return children.isEmpty ? null : children;
  }

  String _extractActivityName(SearchActivityAndFoldersActivityModel activity) {
    switch (activity.activityType) {
      case 'word_wall':
        if (activity.wordWall != null && activity.wordWall!.isNotEmpty) {
          final ww = activity.wordWall![0];
          return (ww is Map ? ww['title'] as String? : null) ?? 'جدار الكلمات';
        }
        break;
      case 'flash_card':
        if (activity.flashCard != null && activity.flashCard!.isNotEmpty) {
          return activity.flashCard![0].title ?? 'بطاقات تعليمية';
        }
        break;
      case 'file':
        if (activity.file != null && activity.file!.isNotEmpty) {
          return activity.file![0].fileName ?? 'ملف';
        }
        break;
      case 'media':
        if (activity.media != null && activity.media!.isNotEmpty) {
          return activity.media![0].mediaName ?? 'وسائط';
        }
        break;
    }
    return _getActivityTypeName(activity.activityType ?? '');
  }

  Widget _buildFolderItem(SearchActivityAndFoldersFolderModel folder) {
    return InkWell(
      onTap: () => _navigateToFolder(folder),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            // Folder Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(Icons.folder, color: Colors.grey[600], size: 24),
            ),
            SizedBox(width: 12.w),

            // Folder Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    folder.name ?? 'مجلد',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (folder.fullPath != null) ...[
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.folder_outlined,
                          size: 12,
                          color: Colors.grey[500],
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            folder.fullPath!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (folder.children != null || folder.activities != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      '${folder.children?.length ?? 0} مجلد فرعي • ${folder.activities?.length ?? 0} نشاط',
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ],
              ),
            ),

            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(SearchActivityAndFoldersActivityModel activity) {
    final activityType = activity.activityType ?? '';
    final activityId = (activity.id ?? 0).toString();

    String activityName = '';
    String activityDetails = '';

    if (activityType == 'flash_card' &&
        activity.flashCard != null &&
        activity.flashCard!.isNotEmpty) {
      activityName = activity.flashCard![0].title ?? 'Flash Card';
      activityDetails = '${activity.flashCard![0].questions?.length ?? 0} سؤال';
    } else if (activityType == 'file' &&
        activity.file != null &&
        activity.file!.isNotEmpty) {
      activityName = activity.file![0].fileName ?? 'ملف';
      activityDetails = activity.file![0].fileType ?? '';
    } else if (activityType == 'media' &&
        activity.media != null &&
        activity.media!.isNotEmpty) {
      activityName = activity.media![0].mediaName ?? 'وسائط';
      activityDetails = activity.media![0].mediaType ?? '';
    } else if (activityType == 'word_wall' &&
        activity.wordWall != null &&
        activity.wordWall!.isNotEmpty) {
      activityName = activity.wordWall![0].title ?? 'Word Wall';
      activityDetails = 'نشاط تفاعلي';
    } else {
      activityName = _getActivityTypeName(activityType);
    }

    final bool isLoading = _loadingActivities[activityId] == true;
    final bool isAssigned = _assignedActivities[activityId] == true;

    return InkWell(
      onTap: () {
        _navigateToActivity(
          activityType,
          int.tryParse(activityId) ?? 0,
          activityName,
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            // Activity Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(
                _getActivityIcon(activityType),
                color: Colors.blue[600],
                size: 24,
              ),
            ),
            SizedBox(width: 12.w),

            // Activity Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activityName,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _getActivityTypeName(activityType),
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blue[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      if (activityDetails.isNotEmpty) ...[
                        SizedBox(width: 8.w),
                        Text(
                          activityDetails,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

            // زرار الإضافة - نفس منطق GoogleDriveUI بالظبط
            SizedBox(
              width: 36,
              height: 36,
              child: isLoading
                  // 1️⃣ loading بس لهذا النشاط
                  ? Padding(
                      padding: EdgeInsets.all(6),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.green[600],
                      ),
                    )
                  : isAssigned
                  // 2️⃣ تم الإضافة - أيقونة check ثابتة
                  ? Icon(Icons.check_circle, color: Colors.green[600], size: 28)
                  // 3️⃣ لسه ما اتضافش - زرار الإضافة
                  : IconButton(
                      onPressed: () => _onAddActivityTap(activityId),
                      icon: Icon(
                        Icons.add_circle_outline,
                        color: Colors.green[600],
                        size: 28,
                      ),
                      tooltip: 'إضافة للمستخدم',
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
