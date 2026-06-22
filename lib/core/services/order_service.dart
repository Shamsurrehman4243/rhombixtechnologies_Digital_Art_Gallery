import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/order_model.dart';

class OrderService {
  final db = FirebaseFirestore.instance;

  Future<void> createOrder(OrderModel order) async {
    await db.collection("orders").doc(order.id).set(order.toMap());
  }

  Future<void> updateStatus(String orderId, String status) async {
    await db.collection("orders").doc(orderId).update({"status": status});
  }

  Stream<List<OrderModel>> getOrders(String buyerId) {
    return db
        .collection("orders")
        .where("buyerId", isEqualTo: buyerId)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map(
          (e) => e.docs.map((x) => OrderModel.fromMap(x.id, x.data())).toList(),
        );
  }

  Stream<double> getRevenue(String artistId) {
    return db
        .collection("orders")
        .where("artistId", isEqualTo: artistId)
        .where("status", isEqualTo: "paid")
        .snapshots()
        .map((snap) {
          double total = 0;

          for (final doc in snap.docs) {
            total += (doc["price"] as num).toDouble();
          }

          return total;
        });
  }

  Stream<Map<String, dynamic>> salesAnalytics(String artistId) {
    return db
        .collection("orders")
        .where("artistId", isEqualTo: artistId)
        .where("status", isEqualTo: "paid")
        .snapshots()
        .map((snap) {
          double revenue = 0;

          for (final o in snap.docs) {
            revenue += (o["price"] as num).toDouble();
          }

          return {"orders": snap.docs.length, "revenue": revenue};
        });
  }

  Stream<List<String>> purchased(String uid) {
    return db
        .collection("orders")
        .where("buyerId", isEqualTo: uid)
        .where("status", isEqualTo: "paid")
        .snapshots()
        .map((snap) {
          return snap.docs.map((e) => e["artworkId"] as String).toList();
        });
  }

  Stream<Map<String, double>> monthlyRevenue(String artistId) {
    return db
        .collection("orders")
        .where("artistId", isEqualTo: artistId)
        .where("status", isEqualTo: "paid")
        .snapshots()
        .map((snap) {
          final result = <String, double>{};

          for (final doc in snap.docs) {
            final ts = doc["createdAt"] as Timestamp;

            final key = "${ts.toDate().year}-${ts.toDate().month}";

            result[key] = (result[key] ?? 0) + (doc["price"] as num).toDouble();
          }

          return result;
        });
  }
}
