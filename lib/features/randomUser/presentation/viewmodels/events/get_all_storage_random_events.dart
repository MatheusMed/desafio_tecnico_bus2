import 'package:desafio_tecnico_bus2/features/core/error/exception_custom_error.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

sealed class GetAllStorageRandomEvents extends Equatable {}

class InitialEvent extends GetAllStorageRandomEvents {
  @override
  List<Object?> get props => [];
}

class LoadingStorageEvent extends GetAllStorageRandomEvents {
  @override
  List<Object?> get props => [];
}

class SuccessStorageEvent extends GetAllStorageRandomEvents {
  final List<UserEntity> lista;
  SuccessStorageEvent(this.lista);

  @override
  List<Object?> get props => [lista];
}

class FailureStorageEvent extends GetAllStorageRandomEvents {
  final ExceptionCustomError error;
  FailureStorageEvent(this.error);

  @override
  List<Object?> get props => [error];
}
