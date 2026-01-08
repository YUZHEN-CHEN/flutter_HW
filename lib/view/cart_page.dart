import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_managerment_class/provider/cart_provider.dart';
import 'package:state_managerment_class/provider/order_provider.dart';
import 'package:state_managerment_class/provider/auth_provider.dart';
import 'package:state_managerment_class/model/order_model.dart';
import 'package:state_managerment_class/view/customer_order_page.dart';

class CartPage extends StatefulWidget {
  //final List<CartItem> initialCart;

  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // late List<CartItem> _localCart;
  //
  // @override
  // void initState() {
  //   super.initState();
  //   // 把外面的狀態複製成本地狀態，會造成跨頁不同步
  //   _localCart = List<CartItem>.from(widget.initialCart);
  // }
  //
  // void _removeAt(int index) {
  //   // setState #3：CartPage 自己在改自己的 cart
  //   setState(() {
  //     _localCart.removeAt(index);
  //   });
  // }
  //
  // int get _totalPrice {
  //   return _localCart.fold(0, (sum, item) => sum + item.product.price);
  // }

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, _) {
        final cart = cartProvider.getCart();
        final total = cartProvider.getTotalPrice();
        return Scaffold(
          appBar: AppBar(
            title: Text('Cart (${cart.length})'),
          ),
          body: cart.isEmpty
              ? const Center(child: Text('Cart is empty'))
              : Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.length,
                  itemBuilder: (context, i) {
                    final item = cart[i];
                    return ListTile(
                      title: Text(item.product.name),
                      subtitle: Text('\$${item.product.price}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => context.read<CartProvider>().removeAt(i),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total: \$$total'),
                    // FilledButton(
                    //   onPressed: () => Navigator.pop(context),
                    //   child: const Text('Back'),
                    // ),
                    FilledButton(
                      onPressed: () {
                        final cart = context.read<CartProvider>().getCart();
                        final username = context.read<AuthProvider>().username;

                        if (cart.isEmpty) return;

                        // 新增訂單
                        context.read<OrderProvider>().addOrder(
                          Order(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            userId: username,
                            items: cart,
                            status: OrderStatus.pending,
                            createdAt: DateTime.now(),
                          ),
                        );

                        // 清空購物車
                        context.read<CartProvider>().clearCart();
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CustomerOrderPage(),
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('下單成功！')),
                        );
                      },
                      child: const Text('下單'),
                    ),

                  ],
                ),
              ),
            ],
          ),
        );
      }
    );
  }
}
