import 'dart:convert';

import 'package:http/http.dart' as http;

class RazorpayService {

  static const String baseUrl =
      "http://192.168.1.7:5000";

  static Future<Map<String, dynamic>>
  createOrder({

    required String token,

    required String planId,

  }) async {

    final response =
    await http.post(

      Uri.parse(
        "$baseUrl/api/members/create-order",
      ),

      headers: {

        "Content-Type":
        "application/json",

        "Authorization":
        "Bearer $token",
      },

      body: jsonEncode({

        "planId": planId,
      }),
    );

    return jsonDecode(response.body);
  }
}