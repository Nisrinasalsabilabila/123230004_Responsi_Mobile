import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartView extends StatelessWidget {
  final CartController cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Basket Items"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return Center(child: Text("Basket is empty."));
        }
        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: cartController.cartItems.length,
          itemBuilder: (context, index) {
            final data = cartController.cartItems[index];
            return Container(
              margin: EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.teal[100]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                leading: Image.network(data['thumbnail'], width: 40),
                title: Text(data['title']),
                subtitle: Text("${data['qty']} pcs x \$${data['price']}"),
                trailing: IconButton(
                  icon: Icon(Icons.clear, color: Colors.red),
                  onPressed: () =>
                      cartController.removeFromCart(data['uniqueKey']),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
