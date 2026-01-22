class TimeZoneEntity {
  final String offset;
  final String description;

  TimeZoneEntity({required this.offset, required this.description});

  factory TimeZoneEntity.fromMap(Map<String, dynamic> map) {
    return TimeZoneEntity(
      offset: map['offset'],
      description: map['description'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'offset': offset, 'description': description};
  }
}
