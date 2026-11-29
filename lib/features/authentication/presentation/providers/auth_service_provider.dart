import 'package:drive_crud/core/providers/api_client_provider.dart';
import 'package:drive_crud/core/providers/shared_preference_service_provider.dart';
import 'package:drive_crud/features/authentication/data/services/linux_auth_service_impl.dart';
import 'package:drive_crud/features/authentication/domain/services/auth_service.dart';
import 'package:drive_crud/features/authentication/presentation/providers/credential_service_provider.dart';
import 'package:drive_crud/features/authentication/presentation/providers/google_sign_in_all_platforms_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  final googleSignIn = ref.watch(googleSignInProvider);
  final credentialService = ref.watch(credentialServiceProvider);
  final apiClient = ref.watch(apiClientProvider);
  final preferences = ref.watch(sharedPreferenceServiceProvider);

  return LinuxAuthServiceImpl(
    client: apiClient,
    googleSignIn: googleSignIn,
    credentialService: credentialService,
    preferences: preferences,
  );
});
