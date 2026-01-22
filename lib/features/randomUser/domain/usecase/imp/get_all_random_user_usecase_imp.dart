import 'package:desafio_tecnico_bus2/features/core/error/exception_custom_error.dart';
import 'package:desafio_tecnico_bus2/features/core/shared/result.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/repositories/i_get_all_random_user_repository.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/usecase/i_get_all_random_user_usecase.dart';

class GetAllRandomUserUsecaseImp implements IGetAllRandomUserUsecase {
  final IGetAllRandomUserRepository _repository;
  GetAllRandomUserUsecaseImp(this._repository);

  @override
  Future<Result<List<UserEntity>, ExceptionCustomError>> call() async {
    return await _repository();
  }
}
