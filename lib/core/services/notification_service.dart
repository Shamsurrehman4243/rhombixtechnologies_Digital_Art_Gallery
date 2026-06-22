import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationService {
  final db = FirebaseFirestore.instance;

  Future<void> send({
    required String userId,
    required String title,
    required String message,
  }) async {
    final id = db.collection("notifications").doc().id;

    await db.collection("notifications").doc(id).set({
      "id": id,
      "userId": userId,
      "title": title,
      "message": message,
      "createdAt": Timestamp.now(),
      "read": false,
    });
  }
}
