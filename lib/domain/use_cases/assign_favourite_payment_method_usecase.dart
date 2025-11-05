import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/assign_favourite_payment_method_entity.dart';

class AssignFavouritePaymentMethodParameter {
  final int paymentMethodId;

  AssignFavouritePaymentMethodParameter({required this.paymentMethodId});
}

class AssignFavouritePaymentMethodUsecase
    extends
        BaseUseCase<
          AssignFavouritePaymentMethodEntity,
          AssignFavouritePaymentMethodParameter
        > {
  final BaseRepository baseRepository;

  AssignFavouritePaymentMethodUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, AssignFavouritePaymentMethodEntity>> call({
    required AssignFavouritePaymentMethodParameter parameter,
  }) async {
    return await baseRepository.assignFavouritePaymentethod(
      paymentMethodId: parameter.paymentMethodId,
    );
  }
}
