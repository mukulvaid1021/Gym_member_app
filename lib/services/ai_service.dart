import 'dart:convert';
import 'package:http/http.dart' as http;

class AiService {

  static const String baseUrl =
      "http://192.168.1.7:5000";

  static Future<String> sendMessage(
      String message) async {

    final response = await http.post(

      Uri.parse(
        "$baseUrl/api/ai/chat",
      ),

      headers: {
        "Content-Type":
        "application/json",
      },

      body: jsonEncode({
        "message": message,
      }),
    );

    final data =
    jsonDecode(response.body);

    return data["reply"];
  }
}