import 'package:cloud_firestore/cloud_firestore.dart';

class ArtworkModel {
  final String id;

  final String title;

  final String description;

  final String imageUrl;

  final double price;

  final String category;

  final String artistId;

  final String artistName;

  final Timestamp createdAt;

  ArtworkModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.artistId,
    required this.artistName,
    required this.createdAt,
  });

  factory ArtworkModel.fromMap(String id, Map<String, dynamic> map) {
    return ArtworkModel(
      id: id,

      title: map["title"] ?? "",

      description: map["description"] ?? "",

      imageUrl: map["imageUrl"] ?? "",

      price: (map["price"] as num?)?.toDouble() ?? 0,

      category: map["category"] ?? "",

      artistId: map["artistId"] ?? "",

      artistName: map["artistName"] ?? "",

      createdAt: map["createdAt"] ?? Timestamp.fromMillisecondsSinceEpoch(0),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      "title": title,

      "description": description,

      "imageUrl": imageUrl,

      "price": price,

      "category": category,

      "artistId": artistId,

      "artistName": artistName,

      "createdAt": createdAt,
    };
  }

  ArtworkModel copyWith({
    String? title,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    String? artistId,
    String? artistName,
  }) {
    return ArtworkModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      category: category ?? this.category,
      artistId: artistId ?? this.artistId,
      artistName: artistName ?? this.artistName,
      createdAt: createdAt,
    );
  }
}
