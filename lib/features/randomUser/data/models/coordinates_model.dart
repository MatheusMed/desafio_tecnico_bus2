import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/coordinates_entity.dart';

extension CoordinatesModel on CoordinatesEntity {
  static CoordinatesEntity fromMap(Map<String, dynamic> map) {
    return CoordinatesEntity(
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'latitude': latitude, 'longitude': longitude};
  }
}
