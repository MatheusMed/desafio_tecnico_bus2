import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/dob_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/id_card_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/location_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/login_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/name_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/picture_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/registred_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';

extension UserModel on UserEntity {
  static UserEntity fromMap(Map<String, dynamic> map) {
    return UserEntity(
      localId: map['localId'],
      gender: map['gender'],
      name: NameEntity.fromMap(map['name']),
      location: LocationEntity.fromMap(map['location']),
      email: map['email'],
      login: LoginEntity.fromMap(map['login']),
      dob: DobEntity.fromMap(map['dob']),
      registered: RegistredEntity.fromMap(map['registered']),
      phone: map['phone'],
      cell: map['cell'],
      id: IdCardEntity.fromMap(map['id']),
      picture: PictureEntity.fromMap(map['picture']),
      nat: map['nat'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'localId': localId,
      'gender': gender,
      'name': name.toMap(),
      'location': location.toMap(),
      'email': email,
      'login': login.toMap(),
      'dob': dob.toMap(),
      'registered': registered.toMap(),
      'phone': phone,
      'cell': cell,
      'id': id.toMap(),
      'picture': picture.toMap(),
      'nat': nat,
    };
  }
}
