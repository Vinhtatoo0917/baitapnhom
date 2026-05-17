import 'food.dart';

class CartItem {
  final String id;
  final Food food;
  int quantity;

  CartItem({
    required this.id,
    required this.food,
    this.quantity = 1,
  });

  double get totalPrice => food.price * quantity;
}
