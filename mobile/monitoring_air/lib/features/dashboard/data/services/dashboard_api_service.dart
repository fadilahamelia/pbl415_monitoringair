import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/config/api_config.dart';
import '../models/dashboard_overview.dart';

class DashboardApiService {
  const DashboardApiService();

  Future<DashboardOverview> fetchDashboardOverview(String period) async {
    final encodedPeriod = period.toLowerCase();

    final responses = await Future.wait<Map<String, dynamic>>([
      _getJson('/api/v1/dashboard/latest', {'period': encodedPeriod}),
      _getJson('/api/v1/sensors/history', {'period': encodedPeriod}),
      _getJson('/api/v1/device/status'),
    ]);

    final latestJson = (responses[0]['data'] as Map<String, dynamic>?) ?? {};
    final historyJson = (responses[1]['data'] as Map<String, dynamic>?) ?? {};
    final deviceJson = (responses[2]['data'] as Map<String, dynamic>?) ?? {};

    return DashboardOverview.fromResponses(
      latestJson: latestJson,
      historyJson: historyJson,
      deviceJson: deviceJson,
    );
  }

  Future<Map<String, dynamic>> _getJson(
    String path, [
    Map<String, String>? queryParameters,
  ]) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}$path').replace(
      queryParameters: queryParameters,
    );

    try {
      final response = await http.get(uri);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return {'success': false, 'data': null};
      }

      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return {'success': false, 'data': null};
    } catch (e) {
      return {'success': false, 'data': null};
    }
  }
}
