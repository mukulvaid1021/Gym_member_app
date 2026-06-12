import 'dart:convert';
import 'package:http/http.dart' as http;

import '../utils/storage.dart';

class MemberService {

  static const String baseUrl =
      "http://192.168.1.7:5000/api";

  static Future<Map<String, dynamic>?>
  getProfile() async {

    final token =
    await StorageHelper.getToken();

    final response = await http.get(

      Uri.parse(
        "$baseUrl/members/profile",
      ),

      headers: {
        "Authorization": "Bearer $token",
      },
    );

    print(
      "PROFILE STATUS: ${response.statusCode}",
    );

    print(
      "PROFILE BODY: ${response.body}",
    );

    if (response.statusCode == 200) {

      return jsonDecode(response.body);

    } else {

      return null;
    }
  }

  static Future<List<dynamic>>
  getAttendanceHistory() async {

    final token =
    await StorageHelper.getToken();

    final response = await http.get(

      Uri.parse(
        "$baseUrl/members/attendance-history",
      ),

      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {

      final data =
      jsonDecode(response.body);

      return data["attendance"];
    }

    return [];
  }
}

