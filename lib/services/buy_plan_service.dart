import 'dart:convert';

import 'package:http/http.dart'
as http;

class BuyPlanService {

  static const String baseUrl =
      "http://192.168.1.7:5000/api/members";

  static Future<bool> buyPlan({

    required String token,
    required String planId,

  }) async {

    final response = await http.post(

      Uri.parse(
        "$baseUrl/buy-plan",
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

    final data =
    jsonDecode(response.body);

    if (response.statusCode == 201) {

      return true;

    } else {

      throw Exception(
        data["message"],
      );
    }
  }
}