// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_activity_and_folders_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchActivityAndFoldersModel _$SearchActivityAndFoldersModelFromJson(
  Map<String, dynamic> json,
) => SearchActivityAndFoldersModel()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..data = json['data'] == null
      ? null
      : SearchActivityAndFoldersDataModel.fromJson(
          json['data'] as Map<String, dynamic>,
        );

Map<String, dynamic> _$SearchActivityAndFoldersModelToJson(
  SearchActivityAndFoldersModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

SearchActivityAndFoldersDataModel _$SearchActivityAndFoldersDataModelFromJson(
  Map<String, dynamic> json,
) => SearchActivityAndFoldersDataModel()
  ..folders = (json['folders'] as List<dynamic>?)
      ?.map(
        (e) => SearchActivityAndFoldersFolderModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList()
  ..activities = json['activities'] as List<dynamic>?
  ..totalFolders = (json['total_folders'] as num?)?.toInt()
  ..totalActivities = (json['total_activities'] as num?)?.toInt();

Map<String, dynamic> _$SearchActivityAndFoldersDataModelToJson(
  SearchActivityAndFoldersDataModel instance,
) => <String, dynamic>{
  'folders': instance.folders?.map((e) => e.toJson()).toList(),
  'activities': instance.activities,
  'total_folders': instance.totalFolders,
  'total_activities': instance.totalActivities,
};

SearchActivityAndFoldersFolderModel
_$SearchActivityAndFoldersFolderModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersFolderModel()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..parentId = json['parent_id']
      ..fullPath = json['full_path'] as String?
      ..parent = json['parent']
      ..children = (json['children'] as List<dynamic>?)
          ?.map(
            (e) => SearchActivityAndFoldersChildModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList()
      ..activities = (json['activities'] as List<dynamic>?)
          ?.map(
            (e) => SearchActivityAndFoldersActivityModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList();

Map<String, dynamic> _$SearchActivityAndFoldersFolderModelToJson(
  SearchActivityAndFoldersFolderModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'parent_id': instance.parentId,
  'full_path': instance.fullPath,
  'parent': instance.parent,
  'children': instance.children?.map((e) => e.toJson()).toList(),
  'activities': instance.activities?.map((e) => e.toJson()).toList(),
};

SearchActivityAndFoldersActivityModel
_$SearchActivityAndFoldersActivityModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersActivityModel()
      ..id = (json['id'] as num?)?.toInt()
      ..activityType = json['activity_type'] as String?
      ..folderId = json['folder_id'] as String?
      ..wordWall = json['word_wall'] as List<dynamic>?
      ..flashCard = (json['flash_card'] as List<dynamic>?)
          ?.map(
            (e) => SearchActivityAndFoldersFlashCardModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList()
      ..file = (json['file'] as List<dynamic>?)
          ?.map(
            (e) => SearchActivityAndFoldersFileElementModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList()
      ..media = (json['media'] as List<dynamic>?)
          ?.map(
            (e) => SearchActivityAndFoldersMediaModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList();

Map<String, dynamic> _$SearchActivityAndFoldersActivityModelToJson(
  SearchActivityAndFoldersActivityModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'activity_type': instance.activityType,
  'folder_id': instance.folderId,
  'word_wall': instance.wordWall,
  'flash_card': instance.flashCard?.map((e) => e.toJson()).toList(),
  'file': instance.file?.map((e) => e.toJson()).toList(),
  'media': instance.media?.map((e) => e.toJson()).toList(),
};

SearchActivityAndFoldersFileElementModel
_$SearchActivityAndFoldersFileElementModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersFileElementModel()
      ..activityId = json['activity_id'] as String?
      ..fileName = json['file_name'] as String?
      ..fileType = json['file_type'] as String?
      ..fileUrl = json['file_url'] as String?;

Map<String, dynamic> _$SearchActivityAndFoldersFileElementModelToJson(
  SearchActivityAndFoldersFileElementModel instance,
) => <String, dynamic>{
  'activity_id': instance.activityId,
  'file_name': instance.fileName,
  'file_type': instance.fileType,
  'file_url': instance.fileUrl,
};

SearchActivityAndFoldersFlashCardModel
_$SearchActivityAndFoldersFlashCardModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersFlashCardModel()
      ..title = json['title'] as String?
      ..activityId = json['activity_id'] as String?
      ..questions = (json['questions'] as List<dynamic>?)
          ?.map(
            (e) => SearchActivityAndFoldersQuestionModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList();

Map<String, dynamic> _$SearchActivityAndFoldersFlashCardModelToJson(
  SearchActivityAndFoldersFlashCardModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'activity_id': instance.activityId,
  'questions': instance.questions?.map((e) => e.toJson()).toList(),
};

SearchActivityAndFoldersQuestionModel
_$SearchActivityAndFoldersQuestionModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersQuestionModel()
      ..question = json['question'] as String?
      ..answer = json['answer'] as String?
      ..flashCardActivityId = json['flash_card_activity_id'] as String?;

Map<String, dynamic> _$SearchActivityAndFoldersQuestionModelToJson(
  SearchActivityAndFoldersQuestionModel instance,
) => <String, dynamic>{
  'question': instance.question,
  'answer': instance.answer,
  'flash_card_activity_id': instance.flashCardActivityId,
};

SearchActivityAndFoldersMediaModel _$SearchActivityAndFoldersMediaModelFromJson(
  Map<String, dynamic> json,
) => SearchActivityAndFoldersMediaModel()
  ..activityId = json['activity_id'] as String?
  ..mediaName = json['media_name'] as String?
  ..mediaType = json['media_type'] as String?
  ..mediaUrl = json['media_url'] as String?;

Map<String, dynamic> _$SearchActivityAndFoldersMediaModelToJson(
  SearchActivityAndFoldersMediaModel instance,
) => <String, dynamic>{
  'activity_id': instance.activityId,
  'media_name': instance.mediaName,
  'media_type': instance.mediaType,
  'media_url': instance.mediaUrl,
};

SearchActivityAndFoldersChildModel _$SearchActivityAndFoldersChildModelFromJson(
  Map<String, dynamic> json,
) => SearchActivityAndFoldersChildModel()
  ..id = (json['id'] as num?)?.toInt()
  ..name = json['name'] as String?
  ..parentId = json['parent_id'] as String?
  ..fullPath = json['full_path'] as String?
  ..parent = json['parent'] == null
      ? null
      : SearchActivityAndFoldersChildModel.fromJson(
          json['parent'] as Map<String, dynamic>,
        );

Map<String, dynamic> _$SearchActivityAndFoldersChildModelToJson(
  SearchActivityAndFoldersChildModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'parent_id': instance.parentId,
  'full_path': instance.fullPath,
  'parent': instance.parent?.toJson(),
};
