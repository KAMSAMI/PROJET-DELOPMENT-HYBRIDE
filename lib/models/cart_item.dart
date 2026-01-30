// lib/models/cart_item.dart
class CartItem {
  final int id;
  final String name;
  final int price;
  final String image;
  final String category;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    this.quantity = 1,
  });

  factory CartItem.fromDish(Map<String, dynamic> dish) {
    return CartItem(
      id: dish['name'].hashCode,
      name: dish['name'],
      price: int.parse(dish['price'].replaceAll(RegExp(r'[^0-9]'), '')),
      image: dish['image'],
      category: dish['category'],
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

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      image: map['image'],
      category: map['category'],
      quantity: map['quantity'],
    );
  }
}