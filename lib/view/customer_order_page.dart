import 'package:provider/provider.dart';
import 'package:state_managerment_class/model/order_model.dart';
import 'package:flutter/material.dart';
import 'package:state_managerment_class/provider/auth_provider.dart';
import 'package:state_managerment_class/provider/order_provider.dart';

class CustomerOrderPage extends StatelessWidget {
  const CustomerOrderPage({super.key});

  String _statusText(OrderStatus status) => switch (status) {
    OrderStatus.pending => '已下單（待接單）',
    OrderStatus.accepted => '店家已接單',
    OrderStatus.preparing => '製作中',
    OrderStatus.ready => '可取餐',
    OrderStatus.delivering => '外送中',
    OrderStatus.completed => '訂單完成',
  };

  Color _statusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending: return Colors.grey;
      case OrderStatus.accepted: return Colors.blue;
      case OrderStatus.preparing: return Colors.orange;
      case OrderStatus.ready: return Colors.green;
      case OrderStatus.delivering: return Colors.purple;
      case OrderStatus.completed: return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('我的訂單')),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, _) {
          // 顧客只看自己的訂單
          final orders = orderProvider.ordersByUser(auth.username!);

          if (orders.isEmpty) {
            return const Center(child: Text('尚無訂單'));
          }

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];

              return Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '訂單 #${order.id.substring(order.id.length - 4)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Chip(
                            label: Text(_statusText(order.status)),
                            backgroundColor: _statusColor(order.status).withOpacity(0.2),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ...order.items.map((item) =>
                          Text('• ${item.product.name} \$${item.product.price}')),
                      const Divider(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '總價 \$${order.totalPrice}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 4),
                      // 顧客頁面不顯示操作按鈕
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
