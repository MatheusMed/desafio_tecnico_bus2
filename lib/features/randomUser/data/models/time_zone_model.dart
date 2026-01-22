import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/time_zone_entity.dart';

extension TimeZoneModel on TimeZoneEntity {
  static TimeZoneEntity fromMap(Map<String, dynamic> map) {
    return TimeZoneEntity(
      offset: map['offset'],
      description: map['description'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'offset': offset, 'description': description};
  }
}
