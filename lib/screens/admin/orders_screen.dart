import 'package:flutter/material.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/services/order_service.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Orders")),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("orders").snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            itemCount: orders.length,

            itemBuilder: (context, i) {
              final order = orders[i];

              return Card(
                child: ListTile(
                  title: Text(order["artworkTitle"]),

                  subtitle: Text(order["status"]),

                  trailing: PopupMenuButton(
                    onSelected: (value) async {
                      await OrderService().updateStatus(order.id, value);
                    },

                    itemBuilder: (context) => [
                      const PopupMenuItem(value: "paid", child: Text("Paid")),

                      const PopupMenuItem(
                        value: "completed",

                        child: Text("Complete"),
                      ),

                      const PopupMenuItem(
                        value: "cancelled",

                        child: Text("Cancel"),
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
