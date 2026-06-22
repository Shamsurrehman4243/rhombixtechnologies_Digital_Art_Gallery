class InvoiceModel {
  final String id;

  final String orderId;

  final double total;

  InvoiceModel({required this.id, required this.orderId, required this.total});

  factory InvoiceModel.fromMap(Map<String, dynamic> map) {
    return InvoiceModel(
      id: map["id"] ?? "",

      orderId: map["orderId"] ?? "",

      total: (map["total"] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {"id": id, "orderId": orderId, "total": total};
  }

  InvoiceModel copyWith({String? orderId, double? total}) {
    return InvoiceModel(
      id: id,
      orderId: orderId ?? this.orderId,
      total: total ?? this.total,
    );
  }
}
