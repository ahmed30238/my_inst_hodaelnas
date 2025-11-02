import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/delete_assigned_payment_method_entity.dart';

class DeleteAssignedPaymentMethodParameter {
  final int paymentMethodId;

  DeleteAssignedPaymentMethodParameter({required this.paymentMethodId});
}

class DeleteAssignedPaymentMethodUsecase
    extends
        BaseUseCase<
          DeleteAssignedPaymentMethodEntity,
          DeleteAssignedPaymentMethodParameter
        > {
  final BaseRepository baseRepository;

  DeleteAssignedPaymentMethodUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, DeleteAssignedPaymentMethodEntity>> call({
    required DeleteAssignedPaymentMethodParameter parameter,
  }) async {
    return await baseRepository.deleteAssigedPaymentMethod(
      paymentMethodId: parameter.paymentMethodId,
    );
  }
}
