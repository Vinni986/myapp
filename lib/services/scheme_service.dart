
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/models/user_profile.dart';

class SchemeService {
  static Future<Map<String, dynamic>> checkEligibility(UserProfile profile) async {
    const String url = 'https://n8n.pseudoclan.com/webhook/scheme-finder';
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(profile.toJson()),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to check eligibility');
      }
    } catch (e) {
      throw Exception('Failed to connect to the server');
    }
  }
}
