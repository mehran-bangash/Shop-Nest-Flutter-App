import 'package:flutter/cupertino.dart';
import 'package:shop_nest/core/utils/utils.dart';
import 'package:shop_nest/models/cart_item_model.dart';
import 'package:shop_nest/services/firebase_services.dart';

class CartViewModel extends ChangeNotifier {
  final FirebaseServices _firebaseServices = FirebaseServices();

  Future<void> storeCartItemData(CartItemModel cartItemModel) async {
    await _firebaseServices.addCartItem(cartItemModel);
  }

  Stream<List<CartItemModel>> showCartItemData() {
    return _firebaseServices.getCartData();
  }

  Future<bool> removeCartItem(String id) async {
    bool check = await _firebaseServices.getDeleteCartData(id);
    if (check) {
      Utils.toastMessage("Item Remove SuccessFully Deleted");
    }

    return check;
  }
}
