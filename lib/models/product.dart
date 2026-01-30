// lib/models/product.dart
class Product {
  final int id;
  final String name;
  final int price;
  final String image;
  final String category;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    this.quantity = 1,
  });

  factory Product.fromItem(Map<String, dynamic> item) {
    return Product(
      id: item['name'].hashCode,
      name: item['name'],
      price: int.parse(item['price'].replaceAll(RegExp(r'[^0-9]'), '')),
      image: item['image'],
      category: item['category'],
    );
  }

  int get totalPrice => price * quantity;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'category': category,
      'quantity': quantity,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      image: map['image'],
      category: map['category'],
      quantity: map['quantity'],
    );
  }
}