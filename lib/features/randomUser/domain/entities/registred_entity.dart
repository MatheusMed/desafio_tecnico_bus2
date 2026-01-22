class RegistredEntity {
  final String date;
  final int age;

  RegistredEntity({required this.date, required this.age});

  factory RegistredEntity.fromMap(Map<String, dynamic> map) {
    return RegistredEntity(date: map['date'], age: map['age']);
  }

  Map<String, dynamic> toMap() {
    return {'date': date, 'age': age};
  }
}
