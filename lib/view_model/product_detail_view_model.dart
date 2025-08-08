import 'package:flutter/cupertino.dart';
class ProductDetailViewModel extends ChangeNotifier {
  int _quantity = 1;
  double _totalPrice = 0;
  double _unitPrice = 0; // 👈 initialized safely

  int get quantity => _quantity;
  double get totalPrice => _totalPrice;

  void setInitialPrice(double price) {
    _unitPrice = price;
    _updateTotalPrice();
  }

  void add() {
    _quantity++;
    _updateTotalPrice();
  }

  void remove() {
    if (_quantity > 1) {
      _quantity--;
      _updateTotalPrice();
    }
  }

  void _updateTotalPrice() {
    _totalPrice = _quantity * _unitPrice;
    notifyListeners();
  }
}
