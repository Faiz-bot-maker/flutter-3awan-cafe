import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/caferesto_model.dart';
import '../models/transaction_model.dart';

class ApiService {
  static const String baseUrl = 'https://3awan-caferesto-api-xd.up.railway.app/api';

  // Ambil daftar menu
  static Future<List<Menu>> fetchMenus() async {
    final response = await http.get(Uri.parse('$baseUrl/menus'));

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List<dynamic> menuList = decoded is Map<String, dynamic> && decoded.containsKey('data')
          ? decoded['data']
          : decoded;

      return menuList.map((menu) => Menu.fromJson(menu)).toList();
    } else {
      throw Exception('Gagal memuat menu (${response.statusCode})');
    }
  }

  // Ambil daftar transaksi
  static Future<List<Transaction>> fetchTransactions() async {
    final response = await http.get(Uri.parse('$baseUrl/transactions'));

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List<dynamic> transactionList = decoded is Map<String, dynamic> && decoded.containsKey('data')
          ? decoded['data']
          : decoded;

      return transactionList.map((tx) => Transaction.fromJson(tx)).toList();
    } else {
      throw Exception('Gagal memuat transaksi (${response.statusCode})');
    }
  }

  // 🔹 Tambah transaksi baru
  static Future<Transaction> createTransaction({
    required List<Map<String, dynamic>> items,
    required String paymentMethod,
    required double totalPrice,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/transactions'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'items': items, // [{menu_id, quantity, total_price}, ...]
        'payment_method': paymentMethod,
        'total_price': totalPrice,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final decoded = json.decode(response.body);
      return Transaction.fromJson(decoded['data'] ?? decoded);
    } else {
      throw Exception('Gagal membuat transaksi (${response.statusCode})');
    }
  }
}
