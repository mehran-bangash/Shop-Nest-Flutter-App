class CartItemModel {
  final String productId;
  final String title;
  final String image;
  final double totalPrice;
  int quantity;

  CartItemModel({
    required this.productId,
    required this.title,
    required this.image,
    required this.totalPrice,
    this.quantity = 1,
  });

  Map<String, dynamic> toMap() {
    return {
      "ProductId": productId,
      "Title": title,
      "Image": image,
      "TotalPrice": totalPrice,
      "Quantity": quantity,
    };
  }

  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
      productId: map['ProductId'],
      title: map['Title'],
      image: map['Image'],
      totalPrice: map['TotalPrice'],
      quantity: map['Quantity'],
    );
  }
}
