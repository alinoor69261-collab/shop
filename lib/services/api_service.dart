import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String _url = 'https://dummyjson.com/products';

  static Future<List<Product>> fetchProducts() async {
    final response =
        await http.get(Uri.parse(_url)).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Server error');
    }

    final data = jsonDecode(response.body);
    final list = data['products'] as List;
    return list.map((item) => Product.fromJson(item)).toList();
  }
}
