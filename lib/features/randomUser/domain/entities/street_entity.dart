class StreetEntity {
  final int number;
  final String name;

  StreetEntity({required this.number, required this.name});

  factory StreetEntity.fromMap(Map<String, dynamic> map) {
    return StreetEntity(number: map['number'], name: map['name']);
  }

  Map<String, dynamic> toMap() {
    return {'number': number, 'name': name};
  }
}
