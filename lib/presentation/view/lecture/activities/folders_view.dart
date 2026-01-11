import 'package:eazifly/data/models/activities_model/get_all_activity_folders_model.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:flutter/material.dart';

import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
  List<FileItem> currentItems = [];
  List<String> pathHistory = ['الأنشطة'];
  List<String> folderIdHistory = ['root'];

  @override
  void initState() {
    super.initState();
    currentItems = getRootItems();
  }

  List<FileItem> getRootItems() {
    // عرض الفولدرات الرئيسية فقط (اللي parent_id = null)
    List<FileItem> items = [];

    if (widget.getAllActivityFoldersEntity?.data != null) {
      for (var folder in widget.getAllActivityFoldersEntity!.data!) {
        // فقط الفولدرات الرئيسية
        if (folder.parentId == null) {
          items.add(_buildFolderItem(folder));
        }
      }
    }

    return items;
  }

  FileItem _buildFolderItem(GetAllActivityFoldersDatumEntity folder) {
    // بناء عنصر الفولدر
    List<FileItem> folderChildren = [];

    // إضافة الفولدرات الفرعية (children)
    if (folder.children != null && folder.children!.isNotEmpty) {
      for (var child in folder.children!) {
        // البحث عن الفولدر الكامل في data
        var fullChildFolder = widget.getAllActivityFoldersEntity!.data!
            .firstWhere(
              (f) => f.id == child.id,
              orElse: () => GetAllActivityFoldersDatumModel.fromJson({
                'id': child.id,
                'name': child.name,
                'parentId': child.parentId,
                'fullPath': child.fullPath,
                'parent': child.parent,
                'children': [],
                'activities': [],
              }),
            );
        folderChildren.add(_buildFolderItem(fullChildFolder));
      }
    }

    // إضافة الأنشطة (activities)
    if (folder.activities != null && folder.activities!.isNotEmpty) {
      for (var activity in folder.activities!) {
        folderChildren.add(
          FileItem(
            id: activity.id.toString(),
            name:
                "${activity.title ?? ''} (${_getActivityTypeLabel(activity.activityType)})",
            isFolder: false,
            modifiedDate: DateTime.now(),
            fileIcon: _getActivityIcon(activity.activityType),
            activityType: activity.activityType,
          ),
        );
      }
    }

    return FileItem(
      id: folder.id.toString(),
      name: folder.name ?? "مجلد",
      isFolder: true,
      modifiedDate: DateTime.now(),
      children: folderChildren.isEmpty ? null : folderChildren,
    );
  }

  IconData _getActivityIcon(String? activityType) {
    switch (activityType) {
      case 'word_wall':
        return Icons.grid_on;
      case 'flash_card':
        return Icons.style;
      case 'file':
        return Icons.insert_drive_file;
      case 'media':
        return Icons.play_circle_outline;
      default:
        return Icons.description;
    }
  }

  String _getActivityTypeLabel(String? activityType) {
    switch (activityType) {
      case 'word_wall':
        return 'جدار الكلمات';
      case 'flash_card':
        return 'بطاقات تعليمية';
      case 'file':
        return 'ملف';
      case 'media':
        return 'وسائط';
      default:
        return 'نشاط';
    }
  }

  void navigateToFolder(FileItem folder) {
    if (folder.isFolder && folder.children != null) {
      setState(() {
        currentItems = folder.children!;
        pathHistory.add(folder.name);
        folderIdHistory.add(folder.id);
      });
    }
  }

  void navigateBack() {
    if (pathHistory.length > 1) {
      setState(() {
        pathHistory.removeLast();
        folderIdHistory.removeLast();

        if (pathHistory.length == 1) {
          currentItems = getRootItems();
        } else {
          // البحث عن المجلد الصحيح في التاريخ
          currentItems = _findFolderById(folderIdHistory.last);
        }
      });
    }
  }

  List<FileItem> _findFolderById(String folderId) {
    if (folderId == 'root') {
      return getRootItems();
    }

    // البحث في جميع الفولدرات
    if (widget.getAllActivityFoldersEntity?.data != null) {
      for (var folder in widget.getAllActivityFoldersEntity!.data!) {
        if (folder.id.toString() == folderId) {
          return _buildFolderItem(folder).children ?? [];
        }
      }
    }

    return getRootItems();
  }

  void onItemTap(FileItem item) {
    if (item.isFolder) {
      navigateToFolder(item);
    } else {
      // هنا يمكنك استدعاء API لجلب تفاصيل النشاط
      _showActivityDetails(item);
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
            Text('النوع: ${_getActivityTypeLabel(activity.activityType)}'),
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
              context.read<LectureCubit>().getActivityById(
                activityId: int.tryParse(activity.id) ?? 0,
              );
              print('Fetch activity details for ID: ${activity.id}');
              Navigator.pop(context);
            },
            child: Text('عرض التفاصيل'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // شريط التنقل (Breadcrumb)
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.grey[50],
          child: Row(
            children: [
              if (pathHistory.length > 1)
                IconButton(
                  icon: Icon(Icons.arrow_back, size: 20),
                  onPressed: navigateBack,
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                ),
              SizedBox(width: 8),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: pathHistory.asMap().entries.map((entry) {
                      int idx = entry.key;
                      String path = entry.value;
                      return Row(
                        children: [
                          Text(
                            path,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: idx == pathHistory.length - 1
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: idx == pathHistory.length - 1
                                  ? Colors.blue[700]
                                  : Colors.grey[600],
                            ),
                          ),
                          if (idx < pathHistory.length - 1)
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

        // قائمة الملفات والمجلدات
        Expanded(
          child: currentItems.isEmpty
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
                        style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: currentItems.length,
                  itemBuilder: (context, index) {
                    final item = currentItems[index];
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
                                    : item.fileIcon ?? Icons.insert_drive_file,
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
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                            IconButton(
                              icon: Icon(
                                Icons.more_vert,
                                color: Colors.grey[600],
                                size: 20,
                              ),
                              onPressed: () {
                                _showOptions(item);
                              },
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
                  print('Fetch folder details for ID: ${item.id}');
                }
              },
            ),
            ListTile(
              leading: Icon(Icons.share),
              title: Text('مشاركة'),
              onTap: () {
                Navigator.pop(context);
                // إضافة وظيفة المشاركة
                print(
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
                  print('Download activity: ${item.id}');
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
