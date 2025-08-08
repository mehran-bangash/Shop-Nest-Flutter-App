import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shop_nest/models/cart_item_model.dart';
import 'package:shop_nest/models/order_model.dart';
import 'package:shop_nest/models/product_model.dart';
import 'package:shop_nest/core/utils/utils.dart';

class FirebaseServices {
  final FirebaseFirestore firestore;

  // Constructor
  FirebaseServices({FirebaseFirestore? firestore})
    : firestore = firestore ?? FirebaseFirestore.instance;

  Future<void> addProduct(ProductModel productModel) async {
    try {
      String productId =
          productModel.productId.toString() ??
          firestore.collection("ProductCatalogInfo").doc().id;

      await firestore
          .collection("ProductCatalogInfo")
          .doc(productId)
          .set(productModel.toMap());

      Utils.toastMessage("Product added successfully!");
    } catch (e) {
      Utils.toastMessage("Something went wrong: $e");
    }
  }

  Future<bool> getProductData(String productId) async {
    try {
      final doc = await firestore
          .collection("ProductCatalogInfo")
          .doc(productId)
          .get();
      return doc.exists;
    } catch (e) {
      Utils.toastMessage("Something went wrong: $e");
      return false;
    }
  }

  Future<void> addCartItem(CartItemModel cartItemModel) async {
    try {
      await firestore
          .collection("CartItemInfo")
          .doc(cartItemModel.productId)
          .set(cartItemModel.toMap());

      Utils.toastMessage("Cart added successfully!");
    } catch (e) {
      Utils.toastMessage("Something went wrong: $e");
    }
  }

  Stream<List<CartItemModel>> getCartData() {
    return firestore
        .collection("CartItemInfo")
        .snapshots()
        .map((snapshot) {
          try {
            return snapshot.docs.map((doc) {
              return CartItemModel.fromMap(doc.data());
            }).toList();
          } catch (e) {
            Utils.toastMessage("Error parsing cart data: $e");
            return <CartItemModel>[]; // return empty list on failure
          }
        })
        .handleError((e) {
          Utils.toastMessage("Error receiving cart stream: $e");
        });
  }

  Future<bool> getDeleteCartData(String cartId) async {
    try {
      await firestore.collection("CartItemInfo").doc(cartId).delete();
      return true;
    } catch (e) {
      Utils.toastMessage("Item is not Deleted: ${e.toString()}");
      return false;
    }
  }
  Future<String> generateOrderId() async {
    final counterRef = FirebaseFirestore.instance.collection('OrderCounter').doc('counter');

    return FirebaseFirestore.instance.runTransaction((transaction) async {
      final snapshot = await transaction.get(counterRef);

      int newOrderNumber = 1;

      if (snapshot.exists) {
        final lastOrderNumber = snapshot['lastOrderNumber'] ?? 0;
        newOrderNumber = lastOrderNumber + 1;
      }

      // Update the counter
      transaction.set(counterRef, {'lastOrderNumber': newOrderNumber});

      // Return formatted order ID
      return 'ORD-${newOrderNumber.toString().padLeft(4, '0')}';
    });
  }
  Future<void> placeOrder(OrderModel orderModel) async {
    try {
      await firestore
          .collection("OrderInformation")
          .doc(orderModel.orderId)
          .set(orderModel.toMap());

      Utils.toastMessage("Order Placed Successfully");
    } catch (e) {
      Utils.toastMessage("❗ Try again: ${e.toString()}");
    }
  }
  Future<OrderModel?> getLatestOrder() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;

      if (userId == null) {
        print("❗ User not logged in");
        return null;
      }

      final snapshot = await firestore
          .collection('OrderInformation')
          .where('userId', isEqualTo: userId)
          .orderBy('orderDateTime', descending: true)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return OrderModel.fromMap(snapshot.docs.first.data());
      } else {
        print("📭 No orders found for user: $userId");
        return null;
      }
    } catch (e) {
      print("🔥 Error fetching latest order: $e");
      return null;
    }
  }
}








