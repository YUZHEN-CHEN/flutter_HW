import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_managerment_class/model/product_model.dart';
import 'package:state_managerment_class/view/cart_page.dart';
// import 'package:state_managerment_class/view/store_order_page.dart';
import 'package:state_managerment_class/widget/catalog_view.dart';
import 'package:state_managerment_class/provider/cart_provider.dart';
import 'package:state_managerment_class/provider/auth_provider.dart';
import 'package:state_managerment_class/view/login_page.dart';
// import 'package:state_managerment_class/view/customer_order_page.dart';
import 'package:state_managerment_class/view/customer_order_page.dart';
import 'package:state_managerment_class/view/store_order_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Product> _products = const [
    Product(id: 'p1', name: 'Latte', price: 130),
    Product(id: 'p2', name: 'Americano', price: 90),
    Product(id: 'p3', name: 'Mocha', price: 150),
    Product(id: 'p4', name: 'Tea', price: 70),
  ];

  @override
  Widget build(BuildContext context) {
    //final int cartCount = _cart.length;

    return Scaffold(
        appBar: AppBar(
            title: Consumer<AuthProvider>(
                builder: (context, auth, _) {
                  final status = !auth.isLoggedIn
                      ? 'no state management'
                      : (auth.role == 'store' ? 'store' : 'customer');

                  return GestureDetector(
            onTap: () {
              if (!auth.isLoggedIn) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              } else {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('切換帳號'),
                    content: Text(
                      '目前登入身分：${auth.roleLabel}\n\n要登出並切換帳號嗎？',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('取消'),
                      ),
                      FilledButton(
                        onPressed: () {
                          auth.logout();
                          Navigator.pop(context);
                        },
                        child: const Text('登出'),
                      ),
                    ],
                  ),
                );
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Catalog'),
                Text(
                  auth.roleLabel,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
                Text('Catalog ($status)'),
              ],
            ),
          );
        },
      ),
      actions: [
        /// 訂單 icon（顧客才有）
        Consumer<AuthProvider>(
          builder: (context, auth, _) {
            if (auth.role != 'customer') return const SizedBox();

            return IconButton(
              icon: const Icon(Icons.receipt_long),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CustomerOrderPage(),
                  ),
                );
              },
            );
          },
        ),
        ///購物車
        Consumer<CartProvider>(
          builder: (context, cartProvider, _) {
            final cartCount = cartProvider.getCartCount();
            return Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartPage()),
                    );
                  },
                ),
                if (cartCount > 0)
                  Positioned(
                    right: 6,
                    top: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(width: 6),
      ],
        ),
        //   title: const Text('Catalog (No State Mgmt)'),
      //   actions: [
      //     Consumer<CartProvider>(
      //       builder: (context, cartProvider, _) {
      //         final cartCount = cartProvider.getCartCount();
      //
      //         return Stack(
      //           alignment: Alignment.center,
      //           children: [
      //             IconButton(
      //               icon: const Icon(Icons.shopping_cart),
      //               onPressed: () async {
      //                 // 跨頁：把 cart 傳進下一頁
      //                 // 問題：CartPage 如果要修改 cart，得想辦法回傳或傳 callback
      //                 await Navigator.push(
      //                   context,
      //                   MaterialPageRoute(
      //                     builder: (_) => CartPage(
      //                       // initialCart: _cart,
      //                     ),
      //                   ),
      //                 );
      //                 // 注意：這裡沒有任何 setState
      //                 // 因為我們「不知道 CartPage 」有沒有改到 HomePage 的 cart
      //               },
      //             ),
      //             if (cartCount > 0)
      //               Positioned(
      //                 right: 6,
      //                 top: 10,
      //                 child: Container(
      //                   padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      //                   decoration: BoxDecoration(
      //                     color: Colors.red,
      //                     borderRadius: BorderRadius.circular(999),
      //                   ),
      //                   child: Text(
      //                     '$cartCount',
      //                     style: const TextStyle(color: Colors.white, fontSize: 12),
      //                   ),
      //                 ),
      //               ),
      //           ],
      //         );
      //       }
      //     ),
      //     const SizedBox(width: 6),
      //   ],
      // ),


      body: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          if (!auth.isLoggedIn) {
            return const Center(child: Text('請先登入'));
          }

          if (auth.role == 'store') {
            return const StoreOrderPage(); // 店家
          }

          return CatalogView( // 顧客
            title: 'Menu',
            products: _products,
          );
        },
      ),
    );
  }
}
