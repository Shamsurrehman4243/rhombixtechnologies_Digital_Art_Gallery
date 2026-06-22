import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final storage = FirebaseStorage.instance;

  Future<String> uploadArtwork(File image) async {
    final fileName = DateTime.now().millisecondsSinceEpoch.toString();

    final ref = storage.ref().child("artworks/$fileName.jpg");

    final task = await ref.putFile(image);

    if (task.state != TaskState.success) {
      throw Exception("Upload failed");
    }

    return await ref.getDownloadURL();
  }
}
