// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';

class FileItem {
  final String name;
  final bool isFolder;
  final String? size;
  final DateTime modifiedDate;
  final List<FileItem>? children;
  final IconData? fileIcon;

  FileItem({
    required this.name,
    required this.isFolder,
    this.size,
    required this.modifiedDate,
    this.children,
    this.fileIcon,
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

  @override
  void initState() {
    super.initState();
    currentItems = getRootItems();
  }

  List<FileItem> getRootItems() {
    return widget.getAllActivityFoldersEntity?.data
            ?.map(
              (e) => FileItem(
                name: e.name ?? "",
                isFolder: e.children!.isNotEmpty,
                modifiedDate: DateTime.now(),
                children: e.children
                    ?.map(
                      (child) => FileItem(
                        name: child.name ?? "",
                        isFolder: child.parent != null,
                        modifiedDate: DateTime.now(),
                        children: [],
                      ),
                    )
                    .toList(),
              ),
            )
            .toList() ??
        [];
    // return [
    //   FileItem(
    //     name: 'المستندات',
    //     isFolder: true,
    //     modifiedDate: DateTime.now().subtract(Duration(days: 2)),
    //     children: [
    //       FileItem(
    //         name: 'السيرة الذاتية.pdf',
    //         isFolder: false,
    //         size: '245 KB',
    //         modifiedDate: DateTime.now().subtract(Duration(days: 5)),
    //         fileIcon: Icons.picture_as_pdf,
    //       ),
    //       FileItem(
    //         name: 'العقود',
    //         isFolder: true,
    //         modifiedDate: DateTime.now().subtract(Duration(days: 10)),
    //         children: [
    //           FileItem(
    //             name: 'عقد العمل.docx',
    //             isFolder: false,
    //             size: '128 KB',
    //             modifiedDate: DateTime.now().subtract(Duration(days: 15)),
    //             fileIcon: Icons.description,
    //           ),
    //         ],
    //       ),
    //     ],
    //   ),
    //   FileItem(
    //     name: 'الصور',
    //     isFolder: true,
    //     modifiedDate: DateTime.now().subtract(Duration(days: 1)),
    //     children: [
    //       FileItem(
    //         name: 'vacation.jpg',
    //         isFolder: false,
    //         size: '2.4 MB',
    //         modifiedDate: DateTime.now().subtract(Duration(days: 3)),
    //         fileIcon: Icons.image,
    //       ),
    //       FileItem(
    //         name: 'family.png',
    //         isFolder: false,
    //         size: '1.8 MB',
    //         modifiedDate: DateTime.now().subtract(Duration(days: 7)),
    //         fileIcon: Icons.image,
    //       ),
    //     ],
    //   ),
    //   FileItem(
    //     name: 'المشاريع',
    //     isFolder: true,
    //     modifiedDate: DateTime.now().subtract(Duration(days: 4)),
    //     children: [
    //       FileItem(
    //         name: 'Project A',
    //         isFolder: true,
    //         modifiedDate: DateTime.now().subtract(Duration(days: 6)),
    //         children: [
    //           FileItem(
    //             name: 'code.dart',
    //             isFolder: false,
    //             size: '45 KB',
    //             modifiedDate: DateTime.now().subtract(Duration(days: 8)),
    //             fileIcon: Icons.code,
    //           ),
    //         ],
    //       ),
    //     ],
    //   ),
    //   FileItem(
    //     name: 'presentation.pptx',
    //     isFolder: false,
    //     size: '5.2 MB',
    //     modifiedDate: DateTime.now().subtract(Duration(hours: 5)),
    //     fileIcon: Icons.slideshow,
    //   ),
    //   FileItem(
    //     name: 'budget.xlsx',
    //     isFolder: false,
    //     size: '892 KB',
    //     modifiedDate: DateTime.now().subtract(Duration(days: 1)),
    //     fileIcon: Icons.table_chart,
    //   ),
    // ];
  }

  void navigateToFolder(FileItem folder) {
    if (folder.isFolder && folder.children != null) {
      setState(() {
        currentItems = folder.children!;
        pathHistory.add(folder.name);
      });
    }
  }

  void navigateBack() {
    if (pathHistory.length > 1) {
      setState(() {
        pathHistory.removeLast();
        if (pathHistory.length == 1) {
          currentItems = getRootItems();
        } else {
          // يمكن تحسين هذا الجزء لاسترجاع المجلد الصحيح
          currentItems = getRootItems();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                      onTap: () {
                        if (item.isFolder) {
                          navigateToFolder(item);
                        }
                      },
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
                                    maxLines: 1,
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
                              onPressed: () {},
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

    // Scaffold(
    //   backgroundColor: Colors.white,
    //   appBar: AppBar(
    //     backgroundColor: Colors.white,
    //     elevation: 0,
    //     leading: IconButton(
    //       icon: Icon(Icons.menu, color: Colors.grey[700]),
    //       onPressed: () {},
    //     ),
    //     title: Image.asset(
    //       MyImages.appLogo, // ضع لوجو Google Drive هنا
    //       height: 40,
    //       errorBuilder: (context, error, stackTrace) {
    //         return Text(
    //           'Drive',
    //           style: TextStyle(
    //             color: Colors.grey[800],
    //             fontSize: 22,
    //             fontWeight: FontWeight.w400,
    //           ),
    //         );
    //       },
    //     ),
    //     actions: [
    //       IconButton(
    //         icon: Icon(Icons.search, color: Colors.grey[700]),
    //         onPressed: () {},
    //       ),
    //       IconButton(
    //         icon: Icon(Icons.more_vert, color: Colors.grey[700]),
    //         onPressed: () {},
    //       ),
    //     ],
    //   ),
    //   body:,

    //   floatingActionButton: FloatingActionButton(
    //     onPressed: () {},
    //     backgroundColor: Colors.blue[600],
    //     child: Icon(Icons.add, size: 28),
    //   ),
    // );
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
