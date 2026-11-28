import 'dart:convert';

import 'package:drive_crud/features/authentication/domain/services/credential_service.dart';

import '../../domain/entities/user.dart';
import '../../domain/services/auth_service.dart';

import 'package:google_sign_in_all_platforms/google_sign_in_all_platforms.dart';

class LinuxAuthServiceImpl extends AuthService {
  final GoogleSignIn googleSignIn;
  final CredentialService credentialService;
  final user = User(
    id: 1,
    name: 'User 1',
  );

  LinuxAuthServiceImpl({
    required this.googleSignIn,
    required this.credentialService,
  });

  @override
  Future<void> initialize() async {}

  @override
  Future<User?> restoreSession() async {
    try {
      final accessToken = await credentialService.getAccessToken();
      if (accessToken != null) {
        return user;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  @override
  Future<User?> signIn() async {
    try {
      final result = await googleSignIn.signIn();

      if (result != null) {
        final credential = jsonEncode(result.toJson());
        await credentialService.saveCredential(credential);
        return user;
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
