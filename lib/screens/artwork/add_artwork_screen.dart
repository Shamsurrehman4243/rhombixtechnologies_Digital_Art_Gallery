import 'dart:io';

import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/services/storage_service.dart';
import '../../core/services/firestore_service.dart';

import '../../models/artwork_model.dart';

class AddArtworkScreen extends StatefulWidget {
  const AddArtworkScreen({super.key});

  @override
  State<AddArtworkScreen> createState() => _AddArtworkScreenState();
}

class _AddArtworkScreenState extends State<AddArtworkScreen> {
  File? image;

  final title = TextEditingController();

  final description = TextEditingController();

  final price = TextEditingController();
  bool loading = false;

  final picker = ImagePicker();

  final storage = StorageService();

  final firestore = FirestoreService();

  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked == null) {
      return;
    }

    setState(() {
      image = File(picked.path);
    });
  }

  Future<void> uploadArtwork() async {
    if (image == null) {
      return;
    }
    if (title.text.trim().length < 3) {
      return;
    }

    if (description.text.trim().length < 10) {
      return;
    }

    if (double.tryParse(price.text) == null) {
      return;
    }

    if (double.parse(price.text) <= 0) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final url = await storage.uploadArtwork(image!);

      final user = FirebaseAuth.instance.currentUser!;

      final id = FirebaseFirestore.instance.collection("artworks").doc().id;

      final artwork = ArtworkModel(
        id: id,
        title: title.text,
        description: description.text,
        imageUrl: url,
        price: double.parse(price.text),
        category: category,
        artistId: user.uid,
        artistName: user.email ?? "Artist",
        createdAt: Timestamp.now(),
      );

      await firestore.addArtwork(artwork);

      if (!mounted) return;

      Navigator.pop(context);
    } finally {
      loading = false;

      if (mounted) {
        setState(() {});
      }
    }
  }

  String category = "Painting";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Artwork")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [
            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Select Image"),
            ),

            if (image != null)
              Container(
                height: 220,
                margin: const EdgeInsets.only(top: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: FileImage(image!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

            const SizedBox(height: 20),

            TextField(
              controller: title,

              decoration: const InputDecoration(labelText: "Title"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: description,

              decoration: const InputDecoration(labelText: "Description"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: price,

              decoration: const InputDecoration(labelText: "Price"),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField(
              initialValue: category,

              items: artworkCategories
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),

              onChanged: (v) {
                category = v!;
              },
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: loading ? null : uploadArtwork,

              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("Upload Artwork"),
            ),
          ],
        ),
      ),
    );
  }
}
