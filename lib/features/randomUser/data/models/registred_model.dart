import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/registred_entity.dart';

extension RegistredModel on RegistredEntity {
  static RegistredEntity fromMap(Map<String, dynamic> map) {
    return RegistredEntity(date: map['date'], age: map['age']);
  }

  Map<String, dynamic> toMap() {
    return {'date': date, 'age': age};
  }
}
