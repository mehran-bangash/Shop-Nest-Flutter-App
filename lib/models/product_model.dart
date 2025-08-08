class ProductModel {
  final int productId;
  final String productTitle;
  final String? productDescription;
  final double productPrice;
  final String productImageUrl;
  final double? productRating;
  final int? productReviewCount;

  ProductModel({
    this.productReviewCount,
    required this.productId,
    required this.productTitle,
    this.productDescription,
    required this.productPrice,
    required this.productImageUrl,
    this.productRating,
  });

  Map<String, dynamic> toMap() {
    return {
      "ProductId": productId,
      "ProductTitle": productTitle,
      "ProductDescription": productDescription,
      "ProductPrice": productPrice,
      "ProductImageUrl": productImageUrl,
      "ProductRating": productRating,
      "ProductReviewCount": productReviewCount,
    };
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      productId: json['id'],
      productTitle: json['title'],
      productPrice: (json['price'] as num).toDouble(),
      productImageUrl: json['image'],
      productDescription: json['description'],
      productRating:(json['rating']['rate'] as num).toDouble(),
      productReviewCount: json['rating']['count'],
    );
  }
}
