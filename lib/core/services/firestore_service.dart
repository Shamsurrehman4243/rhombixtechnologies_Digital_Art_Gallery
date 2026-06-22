import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/artwork_model.dart';

class FirestoreService {
  final db = FirebaseFirestore.instance;

  Future<void> addArtwork(ArtworkModel artwork) async {
    await db.collection("artworks").doc(artwork.id).set(artwork.toMap());
  }

  Stream<List<ArtworkModel>> getMyArtworks(String uid) {
    return db
        .collection("artworks")
        .where("artistId", isEqualTo: uid)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((e) => ArtworkModel.fromMap(e.id, e.data()))
              .toList();
        });
  }

  Stream<List<ArtworkModel>> getArtworks() {
    return db.collection("artworks").snapshots().map((snapshot) {
      print("DOC COUNT = ${snapshot.docs.length}");

      return snapshot.docs
          .map((e) => ArtworkModel.fromMap(e.id, e.data()))
          .toList();
    });
  }

  Future<void> deleteArtwork(String id) async {
    await db.collection("artworks").doc(id).delete();
  }

  Future<void> updateArtwork(ArtworkModel artwork) async {
    await db.collection("artworks").doc(artwork.id).update(artwork.toMap());
  }

  Future<ArtworkModel?> getArtworkById(String id) async {
    final doc = await db.collection("artworks").doc(id).get();

    if (!doc.exists) {
      return null;
    }

    return ArtworkModel.fromMap(doc.id, doc.data()!);
  }

  Future<bool> isOwner(String artworkId, String uid) async {
    final doc = await db.collection("artworks").doc(artworkId).get();

    if (!doc.exists) {
      return false;
    }

    return doc["artistId"] == uid;
  }

  Stream<List<ArtworkModel>> searchArtworks(String query) {
    return db.collection("artworks").snapshots().map((snapshot) {
      return snapshot.docs
          .map((e) => ArtworkModel.fromMap(e.id, e.data()))
          .where((a) {
            final q = query.toLowerCase();

            return a.title.toLowerCase().contains(q) ||
                a.artistName.toLowerCase().contains(q);
          })
          .toList();
    });
  }

  Stream<List<ArtworkModel>> filterCategory(String category) {
    if (category == "All") {
      return getArtworks();
    }

    return db
        .collection("artworks")
        .where("category", isEqualTo: category)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((e) => ArtworkModel.fromMap(e.id, e.data()))
              .toList();
        });
  }
}
