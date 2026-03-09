import 'dart:convert';
import 'package:http/http.dart' as http;
import 'product.dart';

class ApiService {

  static const String baseUrl = "http://YOUR_IP/api.php";

  static Future<List<Product>> fetchProducts() async {
    final res = await http.get(Uri.parse(baseUrl));

    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load");
    }
  }

  static Future createProduct(String name, String price) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "price": price
      }),
    );
  }

  static Future updateProduct(String id, String name, String price) async {
    await http.put(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "id": id,
        "name": name,
        "price": price
      }),
    );
  }

  static Future deleteProduct(String id) async {
    await http.delete(Uri.parse("$baseUrl?id=$id"));
  }
}
