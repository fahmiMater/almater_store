import 'package:almater_store/models/cart_product.dart';

class Cart {
  final int id;
  final int userId;
  final List<CartProduct> products;
  final num total;
  final num discountedTotal;
  final int totalProducts;
  final int totalQuantity;

  Cart({
    required this.id,
    required this.userId,
    required this.products,
    required this.total,
    required this.discountedTotal,
    required this.totalProducts,
    required this.totalQuantity,
  });

  /// Normal named constructor — NOT factory
  Cart.fromJson(Map<String, dynamic> json)
      : id = json["id"],
        userId = json["userId"],
        products = (json["products"] as List)
            .map((e) => CartProduct.fromJson(e))
            .toList(),
        total = json["total"],
        discountedTotal = json["discountedTotal"],
        totalProducts = json["totalProducts"],
        totalQuantity = json["totalQuantity"];

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "products": products.map((p) => p.toJson()).toList(),
        "total": total,
        "discountedTotal": discountedTotal,
        "totalProducts": totalProducts,
        "totalQuantity": totalQuantity,
      };
}
