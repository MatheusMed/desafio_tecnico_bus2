import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/street_entity.dart';

extension StreetModel on StreetEntity {
  static StreetEntity fromMap(Map<String, dynamic> map) {
    return StreetEntity(number: map['number'], name: map['name']);
  }

  Map<String, dynamic> toMap() {
    return {'number': number, 'name': name};
  }
}
