import 'package:desafio_tecnico_bus2/features/core/error/exception_custom_error.dart';
import 'package:desafio_tecnico_bus2/features/core/shared/result.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/i_get_all_random_user_datasource.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/repositories/i_get_all_random_user_repository.dart';

class GetAllRandomUserRepositoryImp implements IGetAllRandomUserRepository {
  final IGetAllRandomUserDatasource _datasource;
  GetAllRandomUserRepositoryImp(this._datasource);
  @override
  Future<Result<List<UserEntity>, ExceptionCustomError>> call() async {
    return await _datasource();
  }
}
