import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_assigned_payment_methods_entity.dart';

class GetAssignedPaymentMethodUsecase
    extends BaseUseCase<GetAssignedPaymentMethodsEntity, NoParameter> {
  final BaseRepository baseRepository;
  GetAssignedPaymentMethodUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAssignedPaymentMethodsEntity>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.getAssignedPaymentMethods();
  }
}
