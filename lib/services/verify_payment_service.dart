import 'dart:convert';

import 'package:http/http.dart'
as http;

class VerifyPaymentService {

  static const String baseUrl =
      "http://192.168.1.7:5000";

  static Future verifyPayment({

    required String token,

    required String razorpayOrderId,

    required String razorpayPaymentId,

    required String razorpaySignature,

    required String planId,

  }) async {

    final response =
    await http.post(

      Uri.parse(
        "$baseUrl/api/members/verify-payment",
      ),

      headers: {

        "Content-Type":
        "application/json",

        "Authorization":
        "Bearer $token",
      },

      body: jsonEncode({

        "razorpay_order_id":
        razorpayOrderId,

        "razorpay_payment_id":
        razorpayPaymentId,

        "razorpay_signature":
        razorpaySignature,

        "planId":
        planId,
      }),
    );

    return jsonDecode(response.body);
  }
}