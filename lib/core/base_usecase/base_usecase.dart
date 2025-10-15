import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:equatable/equatable.dart';


abstract class BaseUseCase<T, Parameter> {
  Future<Either<Failure,T>> call({required Parameter parameter});
}

class NoParameter extends Equatable {
  @override
  List<Object?> get props => [];
  
}