import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/auth_storage.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:3000/api';

  // =========================
  // LOGIN
  // =========================
  static Future<bool> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await AuthStorage.saveToken(data['token']);
      await AuthStorage.saveUsername(username);
      return true;
    }
    return false;
  }

  // =========================
  // REGISTER
  // =========================
  static Future<bool> register(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    return response.statusCode == 201 || response.statusCode == 200;
  }

  // =========================
  // GET PRODUCTS
  // =========================
  static Future<List<dynamic>> getProducts() async {
    final token = await AuthStorage.getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/products'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return jsonDecode(response.body);
  }

  // =========================
  // ADD PRODUCT (FIX + EXTENDED)
  // =========================
  static Future<void> addProduct(
    String name,
    int price,
    String description,
    String image,
    int stock,
    double rating,
  ) async {
    final token = await AuthStorage.getToken();
    await http.post(
      Uri.parse('$baseUrl/products'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'name': name,
        'price': price,
        'description': description,
        'image': image,
        'stock': stock,
        'rating': rating,
      }),
    );
  }

  // =========================
  // UPDATE PRODUCT (FIX + EXTENDED)
  // =========================
  static Future<void> updateProduct(
    int id,
    String name,
    int price,
    String description,
    String image,
    int stock,
    double rating,
  ) async {
    final token = await AuthStorage.getToken();
    await http.put(
      Uri.parse('$baseUrl/products/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'name': name,
        'price': price,
        'description': description,
        'image': image,
        'stock': stock,
        'rating': rating,
      }),
    );
  }

  // =========================
  // DELETE PRODUCT
  // =========================
  static Future<void> deleteProduct(int id) async {
    final token = await AuthStorage.getToken();
    await http.delete(
      Uri.parse('$baseUrl/products/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );
  }
}
