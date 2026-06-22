import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../models/artwork_model.dart';

class FavoriteService {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  Future<void> toggleFavorite(String artworkId) async {
    final ref = db.collection("favorites").doc(uid);

    final snap = await ref.get();

    List<String> items = List<String>.from(snap.data()?["artworks"] ?? []);

    if (items.contains(artworkId)) {
      items.remove(artworkId);
    } else {
      items.add(artworkId);
    }

    await ref.set({"artworks": items}, SetOptions(merge: true));
  }

  Future<bool> isFavorite(String artworkId) async {
    final doc = await db.collection("favorites").doc(uid).get();

    final items = List<String>.from(doc.data()?["artworks"] ?? []);

    return items.contains(artworkId);
  }

  Stream<List<ArtworkModel>> getArtworks() {
    return FirebaseFirestore.instance
        .collection("artworks")
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ArtworkModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Stream<List<String>> favorites() {
    return db
        .collection("favorites")
        .doc(uid)
        .snapshots()
        .map((e) => List<String>.from(e.data()?["artworks"] ?? []));
  }

  Future<void> updateLikes(String artworkId, bool increase) async {
    final ref = db.collection("artworks").doc(artworkId);

    await db.runTransaction((transaction) async {
      final snap = await transaction.get(ref);

      final current = snap.data()?["likes"] ?? 0;

      final updated = increase ? current + 1 : (current > 0 ? current - 1 : 0);

      transaction.update(ref, {"likes": updated});
    });
  }
}
