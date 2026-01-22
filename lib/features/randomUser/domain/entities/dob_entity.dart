class DobEntity {
  final String date;
  final int age;

  DobEntity({required this.date, required this.age});

  factory DobEntity.fromMap(Map<String, dynamic> map) {
    return DobEntity(date: map['date'], age: map['age']);
  }

  Map<String, dynamic> toMap() {
    return {'date': date, 'age': age};
  }
}
