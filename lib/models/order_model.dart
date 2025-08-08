import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String orderId;
  final String userId;
  final double totalPrice;
  final DateTime orderDateTime;
  final String userFullName;
  final String userAddress;
  final String userZipcode;
  final String paymentMethod;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.totalPrice,
    required this.orderDateTime,
    required this.userFullName,
    required this.userAddress,
    required this.userZipcode,
    required this.paymentMethod,
  });

  /// ✅ Convert object to Map for saving to Firestore
  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'userId': userId,
      'totalPrice': totalPrice,
      'orderDateTime': Timestamp.fromDate(orderDateTime), // Store as Timestamp
      'userFullName': userFullName,
      'userAddress': userAddress,
      'userZipcode': userZipcode,
      'paymentMethod': paymentMethod,
    };
  }

  /// ✅ Create object from Firestore document snapshot
  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      orderId: map['orderId'],
      userId: map['userId'],
      totalPrice: (map['totalPrice'] as num).toDouble(),
      orderDateTime: map['orderDateTime'] is Timestamp
          ? (map['orderDateTime'] as Timestamp).toDate()
          : DateTime.parse(map['orderDateTime']), // 🔥 fallback if it's a string
      userFullName: map['userFullName'],
      userAddress: map['userAddress'],
      userZipcode: map['userZipcode'],
      paymentMethod: map['paymentMethod'],
    );
  }


  /// ✅ Create a modified copy of the current object
  OrderModel copyWith({
    String? orderId,
    String? userId,
    double? totalPrice,
    DateTime? orderDateTime,
    String? userFullName,
    String? userAddress,
    String? userZipcode,
    String? paymentMethod,
  }) {
    return OrderModel(
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      totalPrice: totalPrice ?? this.totalPrice,
      orderDateTime: orderDateTime ?? this.orderDateTime,
      userFullName: userFullName ?? this.userFullName,
      userAddress: userAddress ?? this.userAddress,
      userZipcode: userZipcode ?? this.userZipcode,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}
