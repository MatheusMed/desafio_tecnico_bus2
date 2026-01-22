class NameEntity {
  final String title;
  final String first;
  final String last;

  NameEntity({required this.title, required this.first, required this.last});

  factory NameEntity.fromMap(Map<String, dynamic> map) {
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
