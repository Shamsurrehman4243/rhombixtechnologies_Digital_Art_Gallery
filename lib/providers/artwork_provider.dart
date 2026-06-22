import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/services/firestore_service.dart';
import '../models/artwork_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

final artworkProvider = StreamProvider<List<ArtworkModel>>((ref) {
  return FirestoreService().getArtworks();
});

final myArtworkProvider = StreamProvider((ref) {
  final uid = FirebaseAuth.instance.currentUser!.uid;

  return FirestoreService().getMyArtworks(uid);
});
