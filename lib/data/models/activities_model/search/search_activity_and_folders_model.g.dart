// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_activity_and_folders_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchActivityAndFoldersModel _$SearchActivityAndFoldersModelFromJson(
  Map<String, dynamic> json,
) => SearchActivityAndFoldersModel()
  ..data = json['data'] == null
      ? null
      : SearchActivityAndFoldersDataModel.fromJson(
          json['data'] as Map<String, dynamic>,
        )
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$SearchActivityAndFoldersModelToJson(
  SearchActivityAndFoldersModel instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'status': instance.status,
  'message': instance.message,
};

SearchActivityAndFoldersDataModel _$SearchActivityAndFoldersDataModelFromJson(
  Map<String, dynamic> json,
) => SearchActivityAndFoldersDataModel();

Map<String, dynamic> _$SearchActivityAndFoldersDataModelToJson(
  SearchActivityAndFoldersDataModel instance,
) => <String, dynamic>{};

SearchActivityAndFoldersFolderModel
_$SearchActivityAndFoldersFolderModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersFolderModel();

Map<String, dynamic> _$SearchActivityAndFoldersFolderModelToJson(
  SearchActivityAndFoldersFolderModel instance,
) => <String, dynamic>{};

SearchActivityAndFoldersActivityModel
_$SearchActivityAndFoldersActivityModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersActivityModel();

Map<String, dynamic> _$SearchActivityAndFoldersActivityModelToJson(
  SearchActivityAndFoldersActivityModel instance,
) => <String, dynamic>{};

SearchActivityAndFoldersFileElementModel
_$SearchActivityAndFoldersFileElementModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersFileElementModel();

Map<String, dynamic> _$SearchActivityAndFoldersFileElementModelToJson(
  SearchActivityAndFoldersFileElementModel instance,
) => <String, dynamic>{};

SearchActivityAndFoldersFlashCardModel
_$SearchActivityAndFoldersFlashCardModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersFlashCardModel();

Map<String, dynamic> _$SearchActivityAndFoldersFlashCardModelToJson(
  SearchActivityAndFoldersFlashCardModel instance,
) => <String, dynamic>{};

SearchActivityAndFoldersQuestionModel
_$SearchActivityAndFoldersQuestionModelFromJson(Map<String, dynamic> json) =>
    SearchActivityAndFoldersQuestionModel();

Map<String, dynamic> _$SearchActivityAndFoldersQuestionModelToJson(
  SearchActivityAndFoldersQuestionModel instance,
) => <String, dynamic>{};

SearchActivityAndFoldersMediaModel _$SearchActivityAndFoldersMediaModelFromJson(
  Map<String, dynamic> json,
) => SearchActivityAndFoldersMediaModel();

Map<String, dynamic> _$SearchActivityAndFoldersMediaModelToJson(
  SearchActivityAndFoldersMediaModel instance,
) => <String, dynamic>{};

SearchActivityAndFoldersChildModel _$SearchActivityAndFoldersChildModelFromJson(
  Map<String, dynamic> json,
) => SearchActivityAndFoldersChildModel();

Map<String, dynamic> _$SearchActivityAndFoldersChildModelToJson(
  SearchActivityAndFoldersChildModel instance,
) => <String, dynamic>{};
