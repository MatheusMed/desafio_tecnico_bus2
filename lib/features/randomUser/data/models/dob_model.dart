import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/dob_entity.dart';

extension DobModel on DobEntity {
  static DobEntity fromMap(Map<String, dynamic> map) {
    return DobEntity(date: map['date'], age: map['age']);
  }

  Map<String, dynamic> toMap() {
    return {'date': date, 'age': age};
  }
}
