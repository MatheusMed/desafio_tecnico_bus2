import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/coordinates_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/location_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/street_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/time_zone_entity.dart';

extension LocationModel on LocationEntity {
  static LocationEntity fromMap(Map<String, dynamic> map) {
    return LocationEntity(
      street: StreetEntity.fromMap(map['street']),
      city: map['city'],
      state: map['state'],
      country: map['country'],
      postcode: map['postcode'],
      coordinates: CoordinatesEntity.fromMap(map['coordinates']),
      timezone: TimeZoneEntity.fromMap(map['timezone']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'street': street.toMap(),
      'city': city,
      'state': state,
      'country': country,
      'postcode': postcode,
      'coordinates': coordinates.toMap(),
      'timezone': timezone.toMap(),
    };
  }
}
