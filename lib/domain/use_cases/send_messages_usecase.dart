import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/chat_model/send_messages_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/send_messages_entities.dart';

class SendMessagesUsecase
    extends BaseUseCase<SendMessagesEntities, SendMessagesParameters> {
  final BaseRepository baseRepository;

  SendMessagesUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, SendMessagesEntities>> call(
      {required SendMessagesParameters parameter}) async {
    return await baseRepository.sendMessages(
      data: parameter.data,
    );
  }
}

class SendMessagesParameters {
  final SendMessagesTojson data;

  SendMessagesParameters({required this.data});
}
