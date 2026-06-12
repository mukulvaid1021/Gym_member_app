import 'dart:convert';

import 'package:http/http.dart'
as http;

import '../models/plan_model.dart';

class PlanService {

  static const String baseUrl =
      "http://192.168.1.7:5000/api/plans";

  // GET PUBLIC PLANS
  static Future<List<PlanModel>>
  getPlans(String token) async {

    final response = await http.get(

      Uri.parse(
        "$baseUrl/public",
      ),
    );

    if (response.statusCode == 200) {

      final data =
      jsonDecode(response.body);

      return List<PlanModel>.from(

        data.map(
              (x) => PlanModel.fromJson(x),
        ),
      );
    }

    throw Exception(
      "Failed to load plans",
    );
  }
}