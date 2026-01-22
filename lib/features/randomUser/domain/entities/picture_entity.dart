class PictureEntity {
  final String large;
  final String medium;
  final String thumbnail;

  PictureEntity({
    required this.large,
    required this.medium,
    required this.thumbnail,
  });

  factory PictureEntity.fromMap(Map<String, dynamic> map) {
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
