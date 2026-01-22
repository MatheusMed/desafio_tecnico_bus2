import 'package:desafio_tecnico_bus2/features/core/database/i_storage.dart';
import 'package:desafio_tecnico_bus2/features/core/error/exception_custom_error.dart';
import 'package:desafio_tecnico_bus2/features/core/shared/result.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/i_get_all_random_user_datasource_cached.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/models/user_model.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';

class GetAllRandomUserDatasourceCached
    implements IGetAllRandomUserDatasourceCached {
  final IStorage _storage;
  GetAllRandomUserDatasourceCached(this._storage);
  @override
  Future<Result<List<UserEntity>, ExceptionCustomError>> call() async {
    final list = _storage.read<List<dynamic>>('users') ?? [];

    final users = list.map((e) => UserModel.fromMap(e)).toList();

    try {
      return Success<List<UserEntity>, ExceptionCustomError>(users);
    } catch (e) {
      return Failure<List<UserEntity>, ExceptionCustomError>(
        ExceptionCustomError(e.toString()),
      );
    }
  }
}
