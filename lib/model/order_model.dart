import 'package:state_managerment_class/model/product_model.dart';

enum OrderStatus { pending, accepted, preparing, ready, delivering, completed }

class Order {
  final String id;
  final String userId;
  final List<CartItem> items;
  final OrderStatus status;
  final DateTime createdAt;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    this.status = OrderStatus.pending,
    required this.createdAt,
  });

  int get totalPrice => items.fold(0, (sum, item) => sum + item.product.price);

  // ✅ copyWith 方法
  Order copyWith({
    String? id,
    String? userId,
    List<CartItem>? items,
    OrderStatus? status,
    DateTime? createdAt,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

