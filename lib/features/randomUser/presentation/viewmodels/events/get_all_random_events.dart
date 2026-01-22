import 'package:desafio_tecnico_bus2/features/core/error/exception_custom_error.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

sealed class GetAllRandomEvents extends Equatable {}

class InitialEvent extends GetAllRandomEvents {
  @override
  List<Object?> get props => [];
}

class LoadingEvent extends GetAllRandomEvents {
  @override
  List<Object?> get props => [];
}

class SuccessEvent extends GetAllRandomEvents {
  final List<UserEntity> lista;
  SuccessEvent(this.lista);

  @override
  List<Object?> get props => [lista];
}

class FailureEvent extends GetAllRandomEvents {
  final ExceptionCustomError error;
  FailureEvent(this.error);

  @override
  List<Object?> get props => [error];
}
