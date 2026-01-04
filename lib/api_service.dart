import 'dart:convert';
import 'package:http/http.dart' as http;

import 'app_config.dart';

class ApiService {
  static Uri _u(String path) => Uri.parse('${AppConfig.baseUrl}/$path');

  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static dynamic _safeJson(String body) {
    try {
      return jsonDecode(body);
    } catch (_) {
      return {'error': 'Invalid server response'};
    }
  }

  static String _extractError(dynamic data) {
    if (data is Map && data['error'] != null) return data['error'].toString();
    return 'Request failed';
  }

  static Future<void> register({
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      _u('register.php'),
      headers: _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = _safeJson(res.body);
    if (res.statusCode == 200 && data is Map && data['success'] == true) return;
    throw Exception(_extractError(data));
  }

  static Future<int> login({
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      _u('login.php'),
      headers: _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = _safeJson(res.body);
    if (res.statusCode == 200 && data is Map && data['success'] == true) {
      return (data['user_id'] as num).toInt();
    }
    throw Exception(_extractError(data));
  }

  static Future<int> backup({
    required int userId,
    required dynamic backupData,
  }) async {
    final res = await http.post(
      _u('backup.php'),
      headers: _headers,
      body: jsonEncode({'user_id': userId, 'backup_data': backupData}),
    );

    final data = _safeJson(res.body);
    if (res.statusCode == 200 && data is Map && data['success'] == true) {
      return (data['backup_id'] as num).toInt();
    }
    throw Exception(_extractError(data));
  }

  static Future<dynamic> restore({required int userId}) async {
    final res = await http.post(
      _u('restore.php'),
      headers: _headers,
      body: jsonEncode({'user_id': userId}),
    );

    final data = _safeJson(res.body);
    if (res.statusCode == 200 && data is Map && data['success'] == true) {
      return data['backup_data'];
    }
    throw Exception(_extractError(data));
  }
}
