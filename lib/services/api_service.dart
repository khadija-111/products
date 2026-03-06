import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {

  static Future<List<Product>> loadProducts() async {

    final response =
    await http.get(Uri.parse('https://fakestoreapi.com/products'));

    final List data = jsonDecode(response.body);

    return data.map((p) => Product.fromJson(p)).toList();
  }

}