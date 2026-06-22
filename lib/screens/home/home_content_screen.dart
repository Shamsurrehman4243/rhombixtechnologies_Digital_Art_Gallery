import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/artwork_provider.dart';
import '../../widgets/artwork_card.dart';

class HomeContentScreen extends ConsumerStatefulWidget {
  const HomeContentScreen({super.key});

  @override
  ConsumerState<HomeContentScreen> createState() => _HomeContentScreenState();
}

class _HomeContentScreenState extends ConsumerState<HomeContentScreen> {
  String search = "";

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
    final artworks = ref.watch(artworkProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Digital Gallery")),

      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(artworkProvider);
        },

        child: artworks.when(
          loading: () {
            debugPrint("ARTWORK → LOADING");
            return const Center(child: CircularProgressIndicator());
          },

          error: (e, st) {
            debugPrint("ARTWORK ERROR: $e");
            debugPrint(st.toString());

            return Scaffold(body: Center(child: Text("ERROR:\n$e")));
          },

          data: (list) {
            final filtered = list.where((a) {
              final matchesSearch = a.title.toLowerCase().contains(
                search.toLowerCase(),
              );

              final matchesCategory =
                  category == "All" || a.category == category;

              return matchesSearch && matchesCategory;
            }).toList();

            if (filtered.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 180),

                  Icon(Icons.image_not_supported, size: 80),

                  SizedBox(height: 20),

                  Center(child: Text("No artworks found")),
                ],
              );
            }

            return ListView(
              padding: const EdgeInsets.all(20),

              children: [
                TextField(
                  decoration: const InputDecoration(
                    hintText: "Search artwork...",
                    prefixIcon: Icon(Icons.search),
                  ),

                  onChanged: (v) {
                    setState(() {
                      search = v;
                    });
                  },
                ),

                const SizedBox(height: 16),

                DropdownButtonFormField(
                  initialValue: category,

                  items: categories
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),

                  onChanged: (v) {
                    setState(() {
                      category = v!;
                    });
                  },
                ),

                const SizedBox(height: 20),

                ...filtered.map((a) => ArtworkCard(artwork: a)),
              ],
            );
          },
        ),
      ),
    );
  }
}
