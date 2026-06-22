import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../core/services/order_service.dart';

class ArtistDashboardScreen extends StatelessWidget {
  const ArtistDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text("Artist Dashboard")),

      body: StreamBuilder<double>(
        stream: OrderService().getRevenue(uid),

        builder: (context, snapshot) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                const Text("Revenue"),

                Text(
                  "\$${snapshot.data ?? 0}",
                  style: const TextStyle(fontSize: 34),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
