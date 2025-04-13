import 'package:eazifly/domain/entities/get_quiz_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_quiz_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetQuizModel extends GetQuizEntities {
  GetQuizModel();

  factory GetQuizModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizDataModel extends GetQuizDataEntities {
  GetQuizDataModel();

  factory GetQuizDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizQuestionModel extends GetQuizQuestionEntities {
  GetQuizQuestionModel();

  factory GetQuizQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizOptionModel extends GetQuizOptionEntities {
  GetQuizOptionModel();

  factory GetQuizOptionModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizOptionModelToJson(this);
}
