import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_instructor_payment_method_entities.dart';

class GetInstructorPaymentMethodUsecase
    extends BaseUsecase<GetInstructorPaymentMethodEntities, NoParameter> {
  final BaseRepository baseRepository;

  GetInstructorPaymentMethodUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetInstructorPaymentMethodEntities>> call(
      {required NoParameter parameter}) async {
    return await baseRepository.getInstructorPaymentMethod();
  }
}
