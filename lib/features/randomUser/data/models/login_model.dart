import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/login_entity.dart';

extension LoginModel on LoginEntity {
  static LoginEntity fromMap(Map<String, dynamic> map) {
    return LoginEntity(
      uuid: map['uuid'],
      username: map['username'],
      password: map['password'],
      salt: map['salt'],
      md5: map['md5'],
      sha1: map['sha1'],
      sha256: map['sha256'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uuid': uuid,
      'username': username,
      'password': password,
      'salt': salt,
      'md5': md5,
      'sha1': sha1,
      'sha256': sha256,
    };
  }
}
