import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/picture_entity.dart';

extension PictureModel on PictureEntity {
  static PictureEntity fromMap(Map<String, dynamic> map) {
    return PictureEntity(
      large: map['large'],
      medium: map['medium'],
      thumbnail: map['thumbnail'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'large': large, 'medium': medium, 'thumbnail': thumbnail};
  }
}
