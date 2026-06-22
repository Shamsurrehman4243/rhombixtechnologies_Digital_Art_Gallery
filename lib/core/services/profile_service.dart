import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class ProfileService {
  final _db = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  Future<DocumentSnapshot> getProfile() async {
    return await _db.collection("users").doc(uid).get();
  }

  Future<void> updateProfile({required String name, String? imageUrl}) async {
    final data = {"name": name};

    if (imageUrl != null) {
      data["profileImage"] = imageUrl;
    }

    await _db.collection("users").doc(uid).update(data);
  }

  Future<String> uploadImage(File image) async {
    final ref = _storage.ref().child(
      "profiles/$uid-${DateTime.now().millisecondsSinceEpoch}.jpg",
    );

    await ref.putFile(image);

    return await ref.getDownloadURL();
  }

  Future<void> deleteAccount() async {
    await _db.collection("users").doc(uid).delete();

    await FirebaseAuth.instance.currentUser!.delete();
  }
}
