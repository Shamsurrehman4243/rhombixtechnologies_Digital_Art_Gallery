class CartModel {
  final String artworkId;

  CartModel({required this.artworkId});

  Map<String, dynamic> toMap() {
    return {"artworkId": artworkId};
  }
}
