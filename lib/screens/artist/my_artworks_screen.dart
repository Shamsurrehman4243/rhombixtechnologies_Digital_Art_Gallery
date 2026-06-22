import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/artwork_provider.dart';

import '../../widgets/artwork_card.dart';

class MyArtworksScreen extends ConsumerWidget {
  const MyArtworksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final artworks = ref.watch(myArtworkProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("My Artworks")),

      body: artworks.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        error: (e, _) => Center(child: Text(e.toString())),

        data: (list) {
          if (list.isEmpty) {
            return const Center(child: Text("No artworks yet"));
          }

          return ListView(
            padding: const EdgeInsets.all(20),

            children: list.map((e) => ArtworkCard(artwork: e)).toList(),
          );
        },
      ),
    );
  }
}
