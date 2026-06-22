import 'package:flutter/material.dart';

class PurchasedScreen extends StatelessWidget {
  const PurchasedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Purchased Artworks")),

      body: const Center(child: Text("Your purchased artworks appear here")),
    );
  }
}
