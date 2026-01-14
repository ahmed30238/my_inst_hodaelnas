import 'package:eazifly/data/models/activities_model/search/search_activity_and_folders_model.dart';
import 'package:json_annotation/json_annotation.dart';

class SearchActivityAndFoldersEntity {
  @JsonKey(name: "data")
  SearchActivityAndFoldersDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  SearchActivityAndFoldersEntity({
    this.data,
    this.status,
    this.message,
  });
}

class SearchActivityAndFoldersDataEntity {
  @JsonKey(name: "folders")
  List<SearchActivityAndFoldersFolderModel>? folders;
  @JsonKey(name: "activities")
  List<dynamic>? activities;
  @JsonKey(name: "total_folders")
  int? totalFolders;
  @JsonKey(name: "total_activities")
  int? totalActivities;

  SearchActivityAndFoldersDataEntity({
    this.folders,
    this.activities,
    this.totalFolders,
    this.totalActivities,
  });
}

class SearchActivityAndFoldersFolderEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "parent_id")
  dynamic parentId;
  @JsonKey(name: "full_path")
  String? fullPath;
  @JsonKey(name: "parent")
  dynamic parent;
  @JsonKey(name: "children")
  List<SearchActivityAndFoldersChildModel>? children;
  @JsonKey(name: "activities")
  List<SearchActivityAndFoldersActivityModel>? activities;

  SearchActivityAndFoldersFolderEntity({
    this.id,
    this.name,
    this.parentId,
    this.fullPath,
    this.parent,
    this.children,
    this.activities,
  });
}

class SearchActivityAndFoldersActivityEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "activity_type")
  String? activityType;
  @JsonKey(name: "folder_id")
  String? folderId;
  @JsonKey(name: "word_wall")
  List<dynamic>? wordWall;
  @JsonKey(name: "flash_card")
  List<SearchActivityAndFoldersFlashCardModel>? flashCard;
  @JsonKey(name: "file")
  List<SearchActivityAndFoldersFileElementModel>? file;
  @JsonKey(name: "media")
  List<SearchActivityAndFoldersMediaModel>? media;

  SearchActivityAndFoldersActivityEntity({
    this.id,
    this.activityType,
    this.folderId,
    this.wordWall,
    this.flashCard,
    this.file,
    this.media,
  });
}

class SearchActivityAndFoldersFileElementEntity {
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "file_name")
  String? fileName;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "file_url")
  String? fileUrl;

  SearchActivityAndFoldersFileElementEntity({
    this.activityId,
    this.fileName,
    this.fileType,
    this.fileUrl,
  });
}

class SearchActivityAndFoldersFlashCardEntity {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "questions")
  List<SearchActivityAndFoldersQuestionModel>? questions;

  SearchActivityAndFoldersFlashCardEntity({
    this.title,
    this.activityId,
    this.questions,
  });
}

class SearchActivityAndFoldersQuestionEntity {
  @JsonKey(name: "question")
  String? question;
  @JsonKey(name: "answer")
  String? answer;
  @JsonKey(name: "flash_card_activity_id")
  String? flashCardActivityId;

  SearchActivityAndFoldersQuestionEntity({
    this.question,
    this.answer,
    this.flashCardActivityId,
  });
}

class SearchActivityAndFoldersMediaEntity {
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "media_name")
  String? mediaName;
  @JsonKey(name: "media_type")
  String? mediaType;
  @JsonKey(name: "media_url")
  String? mediaUrl;

  SearchActivityAndFoldersMediaEntity({
    this.activityId,
    this.mediaName,
    this.mediaType,
    this.mediaUrl,
  });
}

class SearchActivityAndFoldersChildEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "parent_id")
  String? parentId;
  @JsonKey(name: "full_path")
  String? fullPath;
  @JsonKey(name: "parent")
  SearchActivityAndFoldersChildModel? parent;

  SearchActivityAndFoldersChildEntity({
    this.id,
    this.name,
    this.parentId,
    this.fullPath,
    this.parent,
  });
}