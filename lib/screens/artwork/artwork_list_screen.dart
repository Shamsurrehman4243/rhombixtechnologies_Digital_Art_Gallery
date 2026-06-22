import 'package:flutter/material.dart';

import '../../core/services/firestore_service.dart';

import '../../models/artwork_model.dart';

import '../../widgets/artwork_card.dart';

class ArtworkListScreen extends StatefulWidget {
  const ArtworkListScreen({super.key});

  @override
  State<ArtworkListScreen> createState() => _ArtworkListScreenState();
}

class _ArtworkListScreenState extends State<ArtworkListScreen> {
  final service = FirestoreService();

  final search = TextEditingController();

  String category = "All";

  final categories = [
    "All",
    "Painting",
    "Digital Art",
    "Photography",
    "Illustration",
    "3D Art",
    "Abstract",
    "NFT Art",
  ];

  @override
  Widget build(BuildContext context) {
    Stream<List<ArtworkModel>> stream;

    if (search.text.isNotEmpty) {
      stream = service.searchArtworks(search.text);
    } else {
      stream = service.filterCategory(category);
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Art Gallery")),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),

            child: TextField(
              controller: search,

              decoration: InputDecoration(
                hintText: "Search title or artist",

                prefixIcon: const Icon(Icons.search),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),

              onChanged: (_) {
                setState(() {});
              },
            ),
          ),

          SizedBox(
            height: 50,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,

              itemCount: categories.length,

              itemBuilder: (context, index) {
                final item = categories[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),

                  child: ChoiceChip(
                    label: Text(item),

                    selected: category == item,

                    onSelected: (_) {
                      setState(() {
                        category = item;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: StreamBuilder<List<ArtworkModel>>(
              stream: stream,

              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final artworks = snapshot.data!;

                if (artworks.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(Icons.search_off, size: 80),

                        SizedBox(height: 12),

                        Text("No artworks found"),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    setState(() {});
                  },

                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),

                    itemCount: artworks.length,

                    itemBuilder: (context, index) {
                      return ArtworkCard(artwork: artworks[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
