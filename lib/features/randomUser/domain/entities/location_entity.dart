import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/coordinates_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/street_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/time_zone_entity.dart';

class LocationEntity {
  final StreetEntity street;
  final String city;
  final String state;
  final String country;
  final int postcode;
  final CoordinatesEntity coordinates;
  final TimeZoneEntity timezone;

  LocationEntity({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.coordinates,
    required this.timezone,
  });

  factory LocationEntity.fromMap(Map<String, dynamic> map) {
    return LocationEntity(
      street: StreetEntity.fromMap(map['street']),
      city: map['city'],
      state: map['state'],
      country: map['country'],
      postcode: map['postcode'] ?? 0,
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
