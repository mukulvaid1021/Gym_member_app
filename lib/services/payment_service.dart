import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/payment_model.dart';

class PaymentService {

  static const String baseUrl =
      "http://192.168.1.7:5000/api/members";

  static Future<List<PaymentModel>> getPayments(
      String token) async {

    final response = await http.get(

      Uri.parse("$baseUrl/payments"),

      headers: {
        "Authorization": "Bearer $token",
      },

    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {

      List payments = data['payments'];

      return payments
          .map((e) => PaymentModel.fromJson(e))
          .toList();

    } else {

      throw Exception(
          data['message'] ?? "Failed to load payments");

    }
  }
}