
import 'package:flutter/cupertino.dart';
import 'package:shop_nest/services/firebase_services.dart';
import 'package:shop_nest/services/product_service.dart';
import '../models/product_model.dart';
class ProductViewModel extends ChangeNotifier {
  final ProductService _productService = ProductService();


  List<ProductModel> _allProducts = [];      // Original full list
  List<ProductModel> _filteredProducts = []; // For display/search

  bool isLoading = false;
  String? error;
final FirebaseServices _firebaseServices=FirebaseServices();
  List<ProductModel> get dataList => _filteredProducts;

  Future<void> fetchProductData() async {
    isLoading = true;
    notifyListeners();

    try {
      _allProducts = await _productService.getApiResponse();
      _filteredProducts = _allProducts;
      for (var product in _allProducts) {
        String productId = product.productId.toString();

        final exists = await _firebaseServices.getProductData(productId);
        if (!exists) {
          await _firebaseServices.addProduct(product);
        } else {
          print(" Skipping already existing product: ${product.productTitle}");
        }
      }

      print("Data length: ${_filteredProducts.length}"); //  Debug print
    } catch (e) {
      print("Error in ViewModel: $e"); //  Debug print
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
  Future<void> addProductData(ProductModel productModel) async {
    try {
      await _firebaseServices.addProduct(productModel);
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }


  void searchProducts(String query) {
    if (query.isEmpty) {
      _filteredProducts = _allProducts;
    } else {
      final lowerQuery = query.toLowerCase();
      _filteredProducts = _allProducts.where((product) {
        final titleMatch = product.productTitle.toLowerCase().contains(lowerQuery);
        final priceMatch = product.productPrice.toString().contains(lowerQuery);
        return titleMatch || priceMatch;
      }).toList();
    }
    notifyListeners();
  }
}
