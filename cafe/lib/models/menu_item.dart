class MenuItemModel {
  final String id;
  final String name;
  final String description;
  final int price;
  final String imageUrl;
  int quantity;

  MenuItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
  });

  factory MenuItemModel.fromMap(String id, Map<String, dynamic> data) {
    return MenuItemModel(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0) as int,
      imageUrl: data['imageUrl'] ?? '',
      quantity: 1,
    );
  }
}
