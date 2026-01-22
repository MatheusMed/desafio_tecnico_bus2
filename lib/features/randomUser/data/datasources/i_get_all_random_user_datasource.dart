import 'package:desafio_tecnico_bus2/features/core/error/exception_custom_error.dart';
import 'package:desafio_tecnico_bus2/features/core/shared/result.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';

abstract interface class IGetAllRandomUserDatasource {
  Future<Result<List<UserEntity>, ExceptionCustomError>> call();
}
