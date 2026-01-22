class CoordinatesEntity {
  final String latitude;
  final String longitude;

  CoordinatesEntity({required this.latitude, required this.longitude});

  factory CoordinatesEntity.fromMap(Map<String, dynamic> map) {
    return CoordinatesEntity(
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'latitude': latitude, 'longitude': longitude};
  }
}
