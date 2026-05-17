class Food {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String categoryId;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.categoryId,
  });

  factory Food.fromMap(String id, Map<String, dynamic> data) {
    return Food(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      image: data['image'] ?? '',
      categoryId: data['categoryId'] ?? '',
    );
  }
}
