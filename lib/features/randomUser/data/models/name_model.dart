import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/name_entity.dart';

extension NameModel on NameEntity {
  static NameEntity fromMap(Map<String, dynamic> map) {
    return NameEntity(
      title: map['title'],
      first: map['first'],
      last: map['last'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'first': first, 'last': last};
  }
}
