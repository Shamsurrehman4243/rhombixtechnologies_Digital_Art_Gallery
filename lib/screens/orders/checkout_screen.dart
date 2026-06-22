import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/services/payment_service.dart';
import '../../core/services/order_service.dart';
import '../../core/services/notification_service.dart';

import '../../models/order_model.dart';
import '../../models/artwork_model.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool loading = false;

  Future<void> buy(ArtworkModel artwork) async {
    setState(() {
      loading = true;
    });

    try {
      final success = await PaymentService.pay(artwork.price);

      if (!success) {
        return;
      }

      final buyer = FirebaseAuth.instance.currentUser!;

      final id = FirebaseFirestore.instance.collection("orders").doc().id;

      final order = OrderModel(
        id: id,

        artworkId: artwork.id,

        artworkTitle: artwork.title,

        buyerId: buyer.uid,

        artistId: artwork.artistId,

        price: artwork.price,

        status: "paid",

        createdAt: Timestamp.now(),
      );

      await OrderService().createOrder(order);

      await NotificationService().send(
        userId: artwork.artistId,

        title: "Artwork Sold",

        message: artwork.title,
      );

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Purchase Successful")));
      }
    } finally {
      loading = false;

      if (mounted) {
        setState(() {});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final artwork = ModalRoute.of(context)!.settings.arguments as ArtworkModel;

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),

      body: Center(
        child: ElevatedButton(
          onPressed: loading ? null : () => buy(artwork),

          child: loading
              ? const CircularProgressIndicator()
              : const Text("Pay Now"),
        ),
      ),
    );
  }
}
