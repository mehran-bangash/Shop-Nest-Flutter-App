import 'package:flutter/cupertino.dart';
import 'package:shop_nest/models/order_model.dart';
import 'package:shop_nest/services/firebase_services.dart';

import '../core/utils/utils.dart';

class OrderViewModel extends ChangeNotifier {
  final FirebaseServices _firebaseServices = FirebaseServices();

  Future<void> addOrderData(OrderModel orderModel) async {
    await _firebaseServices.placeOrder(orderModel);
  }
  Future<OrderModel?> getLatestOrderData() async {
    try {
      final order = await _firebaseServices.getLatestOrder();

      if (order != null) {
        print("🔍 User Id ${order.userId} | Latest order fetched: ${order.orderId}, Total: ${order.totalPrice}");
      } else {
        print("ℹ️ No latest order found.");
      }

      return order;
    } catch (e) {
      print("❌ Error getting latest order: $e");
      return null;
    }
  }

}
