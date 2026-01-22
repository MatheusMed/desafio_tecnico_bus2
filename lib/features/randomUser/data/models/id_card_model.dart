import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/id_card_entity.dart';

extension IdCardModel on IdCardEntity {
  static IdCardEntity fromMap(Map<String, dynamic> map) {
    return IdCardEntity(name: map['name'], value: map['value']);
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'value': value};
  }
}
