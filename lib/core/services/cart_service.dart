import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartService {
  final db = FirebaseFirestore.instance;

  final uid = FirebaseAuth.instance.currentUser!.uid;

  Future<void> addToCart(String artworkId) async {
    await db.collection("cart").doc(uid).collection("items").doc(artworkId).set(
      {"artworkId": artworkId},
    );
  }

  Future<void> remove(String artworkId) async {
    await db
        .collection("cart")
        .doc(uid)
        .collection("items")
        .doc(artworkId)
        .delete();
  }

  Future<void> clear() async {
    final docs = await db.collection("cart").doc(uid).collection("items").get();

    for (final d in docs.docs) {
      await d.reference.delete();
    }
  }

  Stream<List<String>> items() {
    return db
        .collection("cart")
        .doc(uid)
        .collection("items")
        .snapshots()
        .map((e) => e.docs.map((x) => x["artworkId"] as String).toList());
  }
}
