import 'package:flutter/material.dart';
import '../core/services/favorite_service.dart';

class FavoriteButton extends StatefulWidget {
  final String artworkId;

  const FavoriteButton({super.key, required this.artworkId});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool liked = false;

  final service = FavoriteService();

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    liked = await service.isFavorite(widget.artworkId);

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () async {
        await service.toggleFavorite(widget.artworkId);

        await service.updateLikes(widget.artworkId, !liked);

        setState(() {
          liked = !liked;
        });
      },
      icon: Icon(
        liked ? Icons.favorite : Icons.favorite_border,
        color: Colors.red,
      ),
    );
  }
}
