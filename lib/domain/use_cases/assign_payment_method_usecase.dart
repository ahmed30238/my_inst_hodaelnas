import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/payment_methods/assign_payment_method_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/assign_payment_method_entities.dart';

class AssignPaymentMethodUsecase
    extends
        BaseUseCase<
          AssignPaymentMethodEntities,
          AssignPaymentMethodParameters
        > {
  final BaseRepository baseRepository;

  AssignPaymentMethodUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, AssignPaymentMethodEntities>> call({
    required AssignPaymentMethodParameters parameter,
  }) async {
    return await baseRepository.assignPaymentMethod(data: parameter.data);
  }
}

class AssignPaymentMethodParameters {
  final AssignPaymentMethodTojson data;

  AssignPaymentMethodParameters({required this.data});
}
