import 'dart:convert';
import 'package:http/http.dart' as http;

class ProfileService {

  static const String baseUrl =
      "http://192.168.1.7:5000/api/members";

  static Future<bool> updateProfile({

    required String token,
    required String name,
    required String phone,

  }) async {

    final response = await http.put(

      Uri.parse(
        "$baseUrl/profile/update",
      ),

      headers: {

        "Content-Type":
        "application/json",

        "Authorization":
        "Bearer $token",
      },

      body: jsonEncode({

        "name": name,
        "phone": phone,

      }),
    );

    final data =
    jsonDecode(response.body);

    if (response.statusCode == 200) {

      return true;

    } else {

      throw Exception(
        data["message"],
      );
    }
  }

  static Future<bool> changePassword({

    required String token,
    required String currentPassword,
    required String newPassword,

  }) async {

    final response = await http.put(

      Uri.parse(
        "$baseUrl/change-password",
      ),

      headers: {

        "Content-Type":
        "application/json",

        "Authorization":
        "Bearer $token",
      },

      body: jsonEncode({

        "currentPassword": currentPassword,
        "newPassword": newPassword,

      }),
    );

    final data =
    jsonDecode(response.body);

    if (response.statusCode == 200) {

      return true;

    } else {

      throw Exception(
        data["message"],
      );
    }
  }
}