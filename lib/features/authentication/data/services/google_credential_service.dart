import 'dart:convert';

import '../../domain/services/credential_service.dart';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class GoogleCredentialService extends CredentialService {
  final FlutterSecureStorage storage;
  static const String credentialKey = 'credential';

  GoogleCredentialService({
    required this.storage,
  });

  @override
  Future<void> saveCredential(String credential) async {
    try {
      await storage.write(
        key: credentialKey,
        value: credential,
      );
    } catch (e) {
      print("Error..");
    }
  }

  @override
  Future<void> clearCredential() async {
    await storage.delete(
      key: credentialKey,
    );
  }

  @override
  Future<String?> getAccessToken() async {
    final credential = await storage.read(
      key: credentialKey,
    );

    if (credential != null) {
      final json = jsonDecode(credential);
      return json['access_token'];
    }

    return null;
  }

  @override
  Future<String?> getRefreshToken() async {
    final credential = await storage.read(
      key: credentialKey,
    );

    if (credential != null) {
      final json = jsonDecode(credential);
      return json['refresh_token'];
    }
    return null;
  }
}
