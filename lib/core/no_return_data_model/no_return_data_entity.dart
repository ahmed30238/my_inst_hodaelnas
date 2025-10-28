import 'package:equatable/equatable.dart';

class NoReturnDataEntity extends Equatable {
  final String? message;
  final int? status;

  const NoReturnDataEntity({this.message, this.status});

  @override
  List<Object?> get props => [message, status];
}
