import 'package:flutter/material.dart';
import '../model/order_model.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  // 取得全部訂單
  List<Order> get orders => List.unmodifiable(_orders);

  // 依照使用者取得訂單
  List<Order> ordersByUser(String username) =>
      _orders.where((o) => o.userId == username).toList();

  void addOrder(Order order) {
    _orders.add(order);
    notifyListeners();
  }

  void updateStatus(String orderId, OrderStatus status) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(status: status);
      notifyListeners();
    }
  }
}


