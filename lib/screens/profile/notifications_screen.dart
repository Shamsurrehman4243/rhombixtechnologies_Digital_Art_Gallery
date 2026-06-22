import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("notifications")
            .orderBy("createdAt", descending: true)
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No Notifications"));
          }

          return ListView.builder(
            itemCount: docs.length,

            itemBuilder: (context, i) {
              final n = docs[i];

              return ListTile(
                leading: const Icon(Icons.notifications),

                title: Text(n["title"]),

                subtitle: Text(n["message"]),
              );
            },
          );
        },
      ),
    );
  }
}
