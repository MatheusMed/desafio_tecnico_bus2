import 'package:desafio_tecnico_bus2/features/core/error/exception_custom_error.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';

sealed class GetAllRandomEvents {}

class InitialEvent extends GetAllRandomEvents {}

class LoadingEvent extends GetAllRandomEvents {}

class SuccessEvent extends GetAllRandomEvents {
  final List<UserEntity> lista;
  SuccessEvent(this.lista);
}

class FailureEvent extends GetAllRandomEvents {
  final ExceptionCustomError error;
  FailureEvent(this.error);
}
