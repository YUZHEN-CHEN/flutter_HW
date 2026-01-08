import 'package:flutter/material.dart';
import '../model/order_model.dart';

class OrderCard extends StatelessWidget {
  final Order order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('訂單編號：${order.id}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('狀態：${order.status}'),
            const SizedBox(height: 6),
            ...order.items.map(
                  (item) => Text(
                '${item.product.name} \$${item.product.price}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
