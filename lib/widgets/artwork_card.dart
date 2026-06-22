import 'package:flutter/material.dart';
import '../models/artwork_model.dart';

class ArtworkCard extends StatefulWidget {
  final ArtworkModel artwork;

  const ArtworkCard({super.key, required this.artwork});

  @override
  State<ArtworkCard> createState() => _ArtworkCardState();
}

class _ArtworkCardState extends State<ArtworkCard> {
  bool isLiked = false;

  void toggle() async {
    setState(() {
      isLiked = !isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          "/artwork-detail",
          arguments: widget.artwork,
        );
      },

      child: Container(
        height: 240,
        margin: const EdgeInsets.only(bottom: 16),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: NetworkImage(widget.artwork.imageUrl),
            fit: BoxFit.cover,
          ),
        ),

        child: Container(
          padding: const EdgeInsets.all(18),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),

            gradient: const LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,

              colors: [Colors.black87, Colors.transparent],
            ),
          ),

          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,

                child: IconButton(
                  onPressed: toggle,

                  icon: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,

                    color: isLiked ? Colors.red : Colors.white,
                  ),
                ),
              ),

              const Spacer(),

              Align(
                alignment: Alignment.bottomLeft,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      widget.artwork.title,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      widget.artwork.artistName,

                      style: const TextStyle(color: Colors.white70),
                    ),

                    const SizedBox(height: 6),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Text("\$${widget.artwork.price}"),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(Icons.favorite, color: Colors.red, size: 18),

                        const SizedBox(width: 6),

                        Text(
                          isLiked ? "Liked" : "Tap to like",

                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
