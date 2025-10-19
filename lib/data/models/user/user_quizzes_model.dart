import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../details/get_user_reports_model.dart';

part 'user_quizzes_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetQuizzesTapsModel extends GetQuizzesTapsEntity {
  GetQuizzesTapsModel();

  factory GetQuizzesTapsModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizzesTapsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizzesTapsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizzesTapsDatumModel extends GetQuizzesTapsDatumEntity {
  GetQuizzesTapsDatumModel();

  factory GetQuizzesTapsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizzesTapsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizzesTapsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizzesTapsQuestionModel extends GetQuizzesTapsQuestionEntity {
  GetQuizzesTapsQuestionModel();

  factory GetQuizzesTapsQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizzesTapsQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizzesTapsQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizzesTapsOptionModel extends GetQuizzesTapsOptionEntity {
  GetQuizzesTapsOptionModel();

  factory GetQuizzesTapsOptionModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizzesTapsOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizzesTapsOptionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizzesTapsUserAnswerModel extends GetQuizzesTapsUserAnswerEntity {
  GetQuizzesTapsUserAnswerModel();

  factory GetQuizzesTapsUserAnswerModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizzesTapsUserAnswerModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizzesTapsUserAnswerModelToJson(this);
}
