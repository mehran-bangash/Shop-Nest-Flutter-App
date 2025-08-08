import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shop_nest/models/product_model.dart';

class ProductService {
  Future<List<ProductModel>> getApiResponse() async {
    try {
      final response = await http.get(Uri.parse("https://fakestoreapi.com/products"));
      if (response.statusCode == 200) {
        print("API Response: ${response.body}"); // ✅ Debug print
        List jsonData = jsonDecode(response.body);
        return jsonData.map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      print("Error fetching data: $e"); // ✅ Debug print
      rethrow;
    }
  }

}
