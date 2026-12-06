class Mission {
  final String id;
  final String title;
  final String description;
  final String category;
  final int xp;

  Mission({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.xp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'xp': xp,
    };
  }

  factory Mission.fromMap(Map<String, dynamic> map) {
    return Mission(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      category: map['category'],
      xp: map['xp'],
    );
  }
}