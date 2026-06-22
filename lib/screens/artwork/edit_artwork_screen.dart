import 'package:flutter/material.dart';

import '../../models/artwork_model.dart';
import '../../core/services/firestore_service.dart';

class EditArtworkScreen extends StatefulWidget {
  const EditArtworkScreen({super.key});

  @override
  State<EditArtworkScreen> createState() => _EditArtworkScreenState();
}

class _EditArtworkScreenState extends State<EditArtworkScreen> {
  final title = TextEditingController();

  final description = TextEditingController();

  final price = TextEditingController();

  bool loaded = false;

  Future<void> update(ArtworkModel artwork) async {
    await FirestoreService().updateArtwork(
      artwork.copyWith(
        title: title.text,
        description: description.text,
        price: double.parse(price.text),
      ),
    );

    if (!mounted) return;

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final artwork = ModalRoute.of(context)!.settings.arguments as ArtworkModel;

    if (!loaded) {
      title.text = artwork.title;

      description.text = artwork.description;

      price.text = artwork.price.toString();

      loaded = true;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Artwork")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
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

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => update(artwork),

              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
