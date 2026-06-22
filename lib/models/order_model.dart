import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id;
  final String artworkId;
  final String artworkTitle;
  final String buyerId;
  final String artistId;
  final double price;
  final String status;
  final Timestamp createdAt;

  OrderModel({
    required this.id,
    required this.artworkId,
    required this.artworkTitle,
    required this.buyerId,
    required this.artistId,
    required this.price,
    required this.status,
    required this.createdAt,
  });

  factory OrderModel.fromMap(String id, Map<String, dynamic> map) {
    return OrderModel(
      id: id,
      artworkId: map["artworkId"] ?? "",
      artworkTitle: map["artworkTitle"] ?? "",
      buyerId: map["buyerId"] ?? "",
      artistId: map["artistId"] ?? "",
      price: (map["price"] as num?)?.toDouble() ?? 0,
      status: map["status"] ?? "",
      createdAt: map["createdAt"] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "artworkId": artworkId,
      "artworkTitle": artworkTitle,
      "buyerId": buyerId,
      "artistId": artistId,
      "price": price,
      "status": status,
      "createdAt": createdAt,
    };
  }

  OrderModel copyWith({String? status}) {
    return OrderModel(
      id: id,
      artworkId: artworkId,
      artworkTitle: artworkTitle,
      buyerId: buyerId,
      artistId: artistId,
      price: price,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}
