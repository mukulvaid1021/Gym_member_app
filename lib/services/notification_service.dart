import 'dart:convert';
import 'package:http/http.dart' as http;

class NotificationService {

  static const String baseUrl =
      "http://192.168.1.7:5000/api/members";

  static Future<List<dynamic>>
  getNotifications(
      String token,
      ) async {

    final response = await http.get(

      Uri.parse(
        "$baseUrl/notifications",
      ),

      headers: {
        "Authorization":
        "Bearer $token",
      },
    );

    final data =
    jsonDecode(response.body);

    return data["notifications"];
  }
  // unread notification
  static Future<int> getUnreadCount(
      String token,
      ) async {

    final response = await http.get(

      Uri.parse(
        "$baseUrl/notifications/unread-count",
      ),

      headers: {
        "Authorization":
        "Bearer $token",
      },
    );

    final data =
    jsonDecode(response.body);

    return data["count"] ?? 0;
  }

  // marked unread
  static Future<void> markAllAsRead(
      String token,
      ) async {

    await http.put(

      Uri.parse(
        "$baseUrl/notifications/read",
      ),

      headers: {
        "Authorization":
        "Bearer $token",
      },
    );
  }
}