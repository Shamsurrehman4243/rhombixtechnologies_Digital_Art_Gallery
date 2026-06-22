import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),

      body: Column(
        children: [
          const Expanded(child: Center(child: Text("Cart Items"))),

          Padding(
            padding: const EdgeInsets.all(20),

            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/checkout");
              },

              child: const Text("Buy All"),
            ),
          ),
        ],
      ),
    );
  }
}
