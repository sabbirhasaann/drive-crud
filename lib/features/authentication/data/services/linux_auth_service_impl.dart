import 'dart:convert';

import 'package:drive_crud/core/network/api_client.dart';
import 'package:drive_crud/core/network/api_endpoints.dart';
import 'package:drive_crud/core/services/shared_preference_service.dart';
import 'package:drive_crud/features/authentication/domain/services/credential_service.dart';

import '../../domain/services/auth_service.dart';

import 'package:google_sign_in_all_platforms/google_sign_in_all_platforms.dart';

class LinuxAuthServiceImpl extends AuthService {
  final ApiClient client;
  final GoogleSignIn googleSignIn;
  final CredentialService credentialService;
  final SharedPreferenceService preferences;

  LinuxAuthServiceImpl({
    required this.client,
    required this.googleSignIn,
    required this.credentialService,
    required this.preferences,
  });

  @override
  Future<void> initialize() async {}

  @override
  Future<Map<String, dynamic>?> restoreSession() async {
    try {
      final accessToken = await credentialService.getAccessToken();
      if (accessToken != null) {
        // return user;
        final String? userJson = await preferences.getStrings('user');
        if (userJson != null) {
          final decodedData = jsonDecode(userJson) as Map<String, dynamic>;
          print("decoded data $userJson");
          return decodedData;
        }
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  @override
  Future<Map<String, dynamic>?> signIn() async {
    try {
      final result = await googleSignIn.signIn();

      if (result != null) {
        final credential = jsonEncode(result.toJson());
        await credentialService.saveCredential(credential);
        final response = await client.get(
          ApiEndpoints.userInfo,
        );

        if (response != null) {
          final userJson = jsonEncode(response);
          await preferences.setString('user', userJson);
          return response;
        }
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  @override
  Future<void> signOut() async {
    try {
      await googleSignIn.signOut();
      await credentialService.clearCredential();
    } catch (e) {
      print(e);
    }
  }
}
