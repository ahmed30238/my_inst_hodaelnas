import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_available_payment_method_entities.dart';

class GetAvailablePaymentMethodUsecase
    extends BaseUseCase<GetAvailablePaymentMethodsEntity, NoParameter> {
  final BaseRepository baseRepository;

  GetAvailablePaymentMethodUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAvailablePaymentMethodsEntity>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.getAvailablePaymentMethod();
  }
}
