import 'base_activity_entity.dart';

class FlashCardEntity extends ActivityEntity {
  final String title;
  final List<FlashCardQuestion> questions;

  const FlashCardEntity({
    required super.id,
    required super.folderId,
    required super.programs,
    required this.title,
    required this.questions,
  }) : super(activityType: 'flash_card');
}

class FlashCardQuestion {
  final int id;
  final String question;
  final String answer;

  const FlashCardQuestion({
    required this.id,
    required this.question,
    required this.answer,
  });
}