import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/view/lecture/activities/activity_dispatcher.dart';
import 'package:eazifly/presentation/view/lecture/activities/widgets/activity_folders_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FileItem {
  final String id;
  final String name;
  final bool isFolder;
  final String? size;
  final DateTime modifiedDate;
  final List<FileItem>? children;
  final IconData? fileIcon;
  final String? activityType;
  final int? programId;

  FileItem({
    required this.id,
    required this.name,
    required this.isFolder,
    this.size,
    required this.modifiedDate,
    this.children,
    this.fileIcon,
    this.activityType,
    this.programId,
  });
}

class GoogleDriveUI extends StatefulWidget {
  final GetAllActivityFoldersEntity? getAllActivityFoldersEntity;

  const GoogleDriveUI({super.key, required this.getAllActivityFoldersEntity});

  @override
  GoogleDriveUIState createState() => GoogleDriveUIState();
}

class GoogleDriveUIState extends State<GoogleDriveUI> {
  late final LectureCubit lectureCubit;

  // تخزين حالة الـ loading والـ assigned لكل activity بـ id منفصل
  final Map<String, bool> _loadingActivities = {};
  final Map<String, bool> _assignedActivities = {};

  @override
  void initState() {
    lectureCubit = LectureCubit.get(context);
    super.initState();
    lectureCubit.initFolderRoot();
  }

  void onItemTap(FileItem item) async {
    if (item.isFolder) {
      lectureCubit.navigateToFolder(item);
    } else {
      await ActivityNavigator.navigate(
        activityType: item.activityType ?? '',
        item: item,
        cubit: lectureCubit,
        context: context,
      );
    }
  }

  Future<void> onAddActivityTap(FileItem item) async {
    // لو النشاط اتضاف قبل كده أو لسه بيتحمل، متعملش حاجة
    if (_assignedActivities[item.id] == true ||
        _loadingActivities[item.id] == true)
      return;

    // ابدأ الـ loading لهذا النشاط بس
    setState(() {
      _loadingActivities[item.id] = true;
    });

    await lectureCubit.assignUserToActivity(
      activityId: int.tryParse(item.id) ?? 0,
    );

    // بعد ما الـ request خلص، شوف النتيجة
    if (mounted) {
      final isSuccess = lectureCubit.state is AssignUserToActivitySuccessState;

      setState(() {
        _loadingActivities[item.id] = false;
        if (isSuccess) {
          _assignedActivities[item.id] = true;
        }
      });
    }
  }

@override
  Widget build(BuildContext context) {
    final bool isLoading = lectureCubit.activityFoldersLoading;
    
    return BlocConsumer<LectureCubit, LectureState>(
      listenWhen: (previous, current) => current is GetAllActivityFoldersSuccessState,
      listener: (context, state) {
        if (state is GetAllActivityFoldersSuccessState) {
          lectureCubit.initFolderRoot();
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            GestureDetector(
              onTap: isLoading
                  ? null
                  : () => Navigator.pushNamed(context, RoutePaths.activitySearchView),
              child: CustomTextFormField(
                hintText: "ابحث في الأنشطة",
                onChanged: (value) {
                  if (value.length >= 3) {
                    lectureCubit.getAllActivityFoldersInLecture(search: value);
                  } else if (value.isEmpty) {}
                },
                controller: lectureCubit.searchInActivitiesController,
                enabled: !isLoading,
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              color: Colors.grey[50],
              child: Row(
                children: [
                  if (lectureCubit.pathHistory.length > 1)
                    IconButton(
                      icon: Icon(Icons.arrow_back, size: 20),
                      onPressed: lectureCubit.navigateBack,
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(),
                    ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: lectureCubit.pathHistory.asMap().entries.map((entry) {
                          int idx = entry.key;
                          String path = entry.value;
                          return Row(
                            children: [
                              Text(
                                path,
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 14,
                                  color:
                                      idx == lectureCubit.pathHistory.length - 1
                                          ? Colors.blue[700]
                                          : Colors.grey[600],
                                ),
                              ),
                              if (idx < lectureCubit.pathHistory.length - 1)
                                Icon(
                                  Icons.chevron_right,
                                  size: 16,
                                  color: Colors.grey[400],
                                ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: isLoading
                  ? const ActivityFoldersLoadingShimmer()
                  : lectureCubit.currentItems.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.folder_open,
                                size: 80,
                                color: Colors.grey[300],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'المجلد فارغ',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: lectureCubit.currentItems.length,
                          itemBuilder: (context, index) {
                            final item = lectureCubit.currentItems[index];

                            final bool isLoadingActivity =
                                _loadingActivities[item.id] == true;
                            final bool isAssigned =
                                _assignedActivities[item.id] == true;

                            return InkWell(
                              onTap: () => onItemTap(item),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Colors.grey[200]!,
                                      width: 0.5,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: item.isFolder
                                            ? Colors.grey[100]
                                            : Colors.blue[50],
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Icon(
                                        item.isFolder
                                            ? Icons.folder
                                            : item.fileIcon ??
                                                  Icons.insert_drive_file,
                                        color: item.isFolder
                                            ? Colors.grey[600]
                                            : Colors.blue[600],
                                        size: 24,
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.name,
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            '${_formatDate(item.modifiedDate)}${item.size != null ? ' • ${item.size}' : ''}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (!item.isFolder)
                                      SizedBox(
                                        width: 36,
                                        height: 36,
                                        child: isLoadingActivity
                                            ? Padding(
                                                padding: EdgeInsets.all(6),
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  color: Colors.green[600],
                                                ),
                                              )
                                            : isAssigned
                                            ? Icon(
                                                Icons.check_circle,
                                                color: Colors.green[600],
                                                size: 28,
                                              )
                                            : IconButton(
                                                onPressed: () =>
                                                    onAddActivityTap(item),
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
                          },
                        ),
            ),
          ],
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'اليوم';
    } else if (difference.inDays == 1) {
      return 'أمس';
    } else if (difference.inDays < 7) {
      return 'منذ ${difference.inDays} أيام';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
