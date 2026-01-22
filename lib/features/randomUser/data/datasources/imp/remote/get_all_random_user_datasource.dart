import 'package:desafio_tecnico_bus2/features/core/constants/constants.dart';
import 'package:desafio_tecnico_bus2/features/core/error/exception_custom_error.dart';
import 'package:desafio_tecnico_bus2/features/core/network/dio_network/i_get_http.dart';
import 'package:desafio_tecnico_bus2/features/core/shared/result.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/i_get_all_random_user_datasource.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/models/user_model.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';

class GetAllRandomUserDatasource implements IGetAllRandomUserDatasource {
  final IGetHttp _getHttp;
  GetAllRandomUserDatasource(this._getHttp);

  @override
  Future<Result<List<UserEntity>, ExceptionCustomError>> call() async {
    try {
      final result = await _getHttp.get(url: url);

      final lista = (result.data["results"] as List)
          .map((e) => UserModel.fromMap(e))
          .toList();

      return Success<List<UserEntity>, ExceptionCustomError>(lista);
    } catch (e) {
      return Failure<List<UserEntity>, ExceptionCustomError>(
        ExceptionCustomError(e.toString()),
      );
    }
  }
}
