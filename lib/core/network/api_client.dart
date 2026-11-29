import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../features/authentication/domain/services/credential_service.dart';

class ApiClient {
  final CredentialService credential;
  final String baseUrl = 'https://www.googleapis.com';

  ApiClient({
    required this.credential,
  });

  Future<Map<String, dynamic>?> get(String endpoint) async {

    final token = await credential.getAccessToken();
    final url = Uri.parse("$baseUrl$endpoint");

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final data = jsonDecode(
        response.body,
      );
      return data;
    } catch (e) {
      print(e);
    }

    return null;
  }
}
