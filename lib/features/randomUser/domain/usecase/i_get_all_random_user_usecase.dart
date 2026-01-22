import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';

abstract class IGetAllRandomUser {
  List<UserEntity> call();
}
