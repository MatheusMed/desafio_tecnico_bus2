class IdCardEntity {
  final String name;
  final String? value;

  IdCardEntity({required this.name, required this.value});

  factory IdCardEntity.fromMap(Map<String, dynamic> map) {
    return IdCardEntity(name: map['name'], value: map['value']);
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'value': value};
  }
}
