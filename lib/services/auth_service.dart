import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String baseUrl = "http://192.168.1.7:5000/api";

  // LOGIN
  static Future<bool> login(
      String phone,
      String password,
      ) async {

    final response = await http.post(
      Uri.parse("$baseUrl/members/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "phone": phone,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      SharedPreferences prefs =
      await SharedPreferences.getInstance();

      await prefs.setString("token", data["token"]);

      return true;
    }

    return false;
  }

  // GET TOKEN
  static Future<String?> getToken() async {
    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    return prefs.getString("token");
  }

  // LOGOUT
  static Future<void> logout() async {
    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    await prefs.remove("token");
  }
}