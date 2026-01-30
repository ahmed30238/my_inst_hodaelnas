import 'dart:developer';

import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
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

  FileItem({
    required this.id,
    required this.name,
    required this.isFolder,
    this.size,
    required this.modifiedDate,
    this.children,
    this.fileIcon,
    this.activityType,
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
      lectureCubit.getActivityById(activityId: int.tryParse(item.id) ?? 0);
      switch (item.activityType) {
        case "word_wall":
          await lectureCubit.getWordWallById(
            wordWallId: int.tryParse(item.id) ?? 0,
            context: context,
          );
          log(
            "activity ${lectureCubit.getWordWallByIdEntity?.data?.iframeUrl}",
          );
          Navigator.pushNamed(
            context,
            RoutePaths.wordWallPath,
            arguments: item.name,
          );
          break;
        case "media":
          Navigator.pushNamed(context, RoutePaths.mediaPath);
          break;
        case "flash_card":
          Navigator.pushNamed(context, RoutePaths.flashCardPath);
          break;
        case "file":
          Navigator.pushNamed(context, RoutePaths.filePath);
          break;
        default:
      }
      // _showActivityDetails(item);
    }
  }

  void _showActivityDetails(FileItem activity) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تفاصيل النشاط'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('الاسم: ${activity.name}'),
            SizedBox(height: 8),
            Text(
              'النوع: ${lectureCubit.getActivityTypeLabel(activity.activityType)}',
            ),
            SizedBox(height: 8),
            Text('ID: ${activity.id}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إغلاق'),
          ),
          ElevatedButton(
            onPressed: () {
              // هنا يمكنك استدعاء API لجلب التفاصيل الكاملة
              // مثال: fetchActivityDetails(activity.id)
              // context.read<LectureCubit>()
              log('Fetch activity details for ID: ${activity.id}');
              // Navigator.pop(context);
            },
            child: Text('عرض التفاصيل'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LectureCubit, LectureState>(
      builder: (context, state) {
        return Column(
          children: [
            CustomTextFormField(
              hintText: "ابحث في الأنشطة",
              onChanged: (value) {
                if (value.length >= 3) {
                  lectureCubit.getAllActivityFoldersInLecture(search: value);
                } else if (value.isEmpty) {}
              },
              controller: lectureCubit.searchInActivitiesController,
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
                        children: lectureCubit.pathHistory.asMap().entries.map((
                          entry,
                        ) {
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
              child: lectureCubit.currentItems.isEmpty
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
                                // الأيقونة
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

                                // معلومات الملف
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

                                // أيقونة الخيارات
                                // IconButton(
                                //   icon: Icon(
                                //     Icons.more_vert,
                                //     color: Colors.grey[600],
                                //     size: 20,
                                //   ),
                                //   onPressed: () {
                                //     _showOptions(item);
                                //   },
                                // ),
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

  void _showOptions(FileItem item) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('التفاصيل'),
              onTap: () {
                Navigator.pop(context);
                if (!item.isFolder) {
                  _showActivityDetails(item);
                } else {
                  // عرض تفاصيل الفولدر
                  log('Fetch folder details for ID: ${item.id}');
                }
              },
            ),
            ListTile(
              leading: Icon(Icons.share),
              title: Text('مشاركة'),
              onTap: () {
                Navigator.pop(context);
                // إضافة وظيفة المشاركة
                log(
                  'Share ${item.isFolder ? 'folder' : 'activity'}: ${item.id}',
                );
              },
            ),
            if (!item.isFolder)
              ListTile(
                leading: Icon(Icons.download),
                title: Text('تحميل'),
                onTap: () {
                  Navigator.pop(context);
                  // إضافة وظيفة التحميل
                  log('Download activity: ${item.id}');
                },
              ),
          ],
        ),
      ),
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
