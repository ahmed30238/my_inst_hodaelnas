import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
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
          wordWallId: activityId,
          context: context,
        );
        Navigator.pushNamed(context, RoutePaths.wordWallPath, arguments: name);
        break;
      case "media":
        Navigator.pushNamed(context, RoutePaths.mediaPath);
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

  IconData _getActivityIcon(String activityType) {
    switch (activityType) {
      case "word_wall":
        return Icons.dashboard;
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
        return "Word Wall";
      case "flash_card":
        return "Flash Card";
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
          Text(
            "${lectureCubit.searchActivityAndFoldersEntity?.data?.folders?.length}",
          ),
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
                    // No results found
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

                  // Display results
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
                              final folder = searchData?.folders![index];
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
                              final activity = searchData?.activities![index];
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

  Widget _buildFolderItem(dynamic folder) {
    return InkWell(
      onTap: () {
        // Navigate to folder
        Navigator.pop(context);
        // You can add navigation logic here to open the folder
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

  Widget _buildActivityItem(dynamic activity) {
    final activityType = activity.activityType ?? '';
    final activityId = activity.id ?? 0;

    // Get activity details based on type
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

    return InkWell(
      onTap: () {
        _navigateToActivity(activityType, activityId, activityName);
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

            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}
