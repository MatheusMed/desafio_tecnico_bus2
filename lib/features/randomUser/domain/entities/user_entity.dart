import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/dob_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/id_card_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/location_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/login_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/name_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/picture_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/registred_entity.dart';

class UserEntity {
  final int? localId;
  final String gender;
  final NameEntity name;
  final LocationEntity location;
  final String email;
  final LoginEntity login;
  final DobEntity dob;
  final RegistredEntity registered;
  final String phone;
  final String cell;
  final IdCardEntity id;
  final PictureEntity picture;
  final String nat;

  UserEntity({
    required this.gender,
    required this.name,
    required this.location,
    required this.email,
    required this.login,
    required this.dob,
    required this.registered,
    required this.phone,
    required this.cell,
    required this.id,
    required this.picture,
    required this.nat,
    this.localId,
  });
}
