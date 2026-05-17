class Category {
  final String id;
  final String name;
  final String image;
  final String culture; // e.g. Asian, European

  Category({
    required this.id,
    required this.name,
    required this.image,
    required this.culture,
  });

  factory Category.fromMap(String id, Map<String, dynamic> data) {
    return Category(
      id: id,
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      culture: data['culture'] ?? '',
    );
  }
}
