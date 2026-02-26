// lib/services/scheme_service.dart
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/models/user_profile.dart';

class SchemeService {
  static const String _webhookUrl =
      'https://n8n.pseudoclan.com/webhook/scheme-finder';

  static Future<Map<String, dynamic>> checkEligibility(
      UserProfile profile) async {
    try {
      final requestBody = profile.toJson();

      debugPrint('═══ SENDING TO n8n ═══');
      debugPrint(jsonEncode(requestBody));
      debugPrint('═════════════════════');

      final response = await http
          .post(
            Uri.parse(_webhookUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(seconds: 30));

      debugPrint('═══ n8n RESPONSE (${response.statusCode}) ═══');
      debugPrint(response.body);
      debugPrint('═══════════════════════════════════════════');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        // ═══════════════════════════════════════
        // n8n returns a LIST like [{ success, user, recommended_schemes }]
        // We need to extract the first item
        // ═══════════════════════════════════════
        if (decoded is List && decoded.isNotEmpty) {
          final firstItem = decoded[0] as Map<String, dynamic>;
          return {
            'success': firstItem['success'] ?? true,
            'user': firstItem['user'],
            'count': firstItem['count'] ?? 0,
            'eligible_schemes': firstItem['recommended_schemes'] ?? [],
            'not_eligible_schemes': firstItem['not_eligible_schemes'] ?? [],
          };
        }

        // If it's already a Map
        if (decoded is Map<String, dynamic>) {
          return {
            'success': decoded['success'] ?? true,
            'user': decoded['user'],
            'count': decoded['count'] ?? 0,
            'eligible_schemes': decoded['recommended_schemes'] ??
                decoded['eligible_schemes'] ??
                [],
            'not_eligible_schemes': decoded['not_eligible_schemes'] ?? [],
          };
        }

        throw Exception('Unexpected response format');
      } else {
        throw Exception(
            'Server error: ${response.statusCode} - ${response.body}');
      }
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        throw Exception('Request timed out. Please try again.');
      }
      rethrow;
    }
  }
}
