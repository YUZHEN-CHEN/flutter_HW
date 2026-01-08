import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/order_provider.dart';
import '../model/order_model.dart';

class StoreOrderPage extends StatelessWidget {
  const StoreOrderPage({super.key});

  // 店家訂單狀態文字
  String _statusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return '已下單（待接單）';
      case OrderStatus.accepted:
        return '店家已接單';
      case OrderStatus.preparing:
        return '製作中';
      case OrderStatus.ready:
        return '可取餐';
      case OrderStatus.delivering:
        return '外送中';
      case OrderStatus.completed:
        return '訂單完成';
    }
  }

  Color _statusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.grey;
      case OrderStatus.accepted:
        return Colors.blue;
      case OrderStatus.preparing:
        return Colors.orange;
      case OrderStatus.ready:
        return Colors.green;
      case OrderStatus.delivering:
        return Colors.purple;
      case OrderStatus.completed:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('店家訂單管理')),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, _) {
          final orders = orderProvider.orders; // 所有訂單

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
                            backgroundColor: _statusColor(order.status).withAlpha(51),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ...order.items.map(
                            (item) =>
                            Text('• ${item.product.name} \$${item.product.price}'),
                      ),
                      const Divider(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '總價 \$${order.totalPrice}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // 店家操作按鈕
                      Row(
                        children: [
                          if (order.status == OrderStatus.pending)
                            FilledButton(
                              onPressed: () => orderProvider.updateStatus(order.id, OrderStatus.accepted),
                              child: const Text('接單'),
                            ),
                          if (order.status == OrderStatus.accepted)
                            FilledButton(
                              onPressed: () => orderProvider.updateStatus(order.id, OrderStatus.preparing),
                              child: const Text('製作中'),
                            ),
                          if (order.status == OrderStatus.preparing)
                            FilledButton(
                              onPressed: () => orderProvider.updateStatus(order.id, OrderStatus.ready),
                              child: const Text('製作完成'),
                            ),
                          if (order.status == OrderStatus.ready)
                            FilledButton(
                              onPressed: () => orderProvider.updateStatus(order.id, OrderStatus.delivering),
                              child: const Text('外送中'),
                            ),
                          if (order.status == OrderStatus.delivering)
                            FilledButton(
                              onPressed: () => orderProvider.updateStatus(order.id, OrderStatus.completed),
                              child: const Text('訂單完成'),
                            ),
                        ],
                      ),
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

