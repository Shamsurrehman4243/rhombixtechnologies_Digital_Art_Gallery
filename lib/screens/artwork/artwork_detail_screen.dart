import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../models/artwork_model.dart';
import '../../core/services/firestore_service.dart';

class ArtworkDetailScreen extends StatelessWidget {
  const ArtworkDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final artwork = ModalRoute.of(context)!.settings.arguments as ArtworkModel;

    final currentUid = FirebaseAuth.instance.currentUser?.uid;

    final isOwner = currentUid == artwork.artistId;

    return Scaffold(
      appBar: AppBar(title: const Text("Artwork")),

      body: ListView(
        children: [
          Image.network(artwork.imageUrl, height: 320, fit: BoxFit.cover),

          Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  artwork.title,

                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text("By ${artwork.artistName}"),

                const SizedBox(height: 10),

                Chip(label: Text(artwork.category)),

                const SizedBox(height: 16),

                Text(artwork.description),

                const SizedBox(height: 20),

                Text(
                  "\$${artwork.price}",

                  style: const TextStyle(fontSize: 24),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        "/checkout",
                        arguments: artwork,
                      );
                    },

                    child: const Text("Buy Artwork"),
                  ),
                ),

                const SizedBox(height: 20),

                if (isOwner)
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              "/edit-artwork",

                              arguments: artwork,
                            );
                          },

                          child: const Text("Edit"),
                        ),
                      ),

                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            "/checkout",
                            arguments: artwork,
                          );
                        },

                        child: const Text("Buy Artwork"),
                      ),

                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),

                          onPressed: () async {
                            await FirestoreService().deleteArtwork(artwork.id);

                            if (!context.mounted) return;

                            Navigator.pop(context);
                          },

                          child: const Text("Delete"),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
