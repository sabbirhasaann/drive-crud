import 'package:drive_crud/core/config/app_config.dart';
import 'package:drive_crud/features/authentication/presentation/providers/google_sign_in_all_platforms_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in_all_platforms/google_sign_in_all_platforms.dart';

import 'app/my_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.validate();

  final googleSignIn = GoogleSignIn(
    params: GoogleSignInParams(
      clientId: AppConfig.googleClientId,
      clientSecret: AppConfig.googleClientSecret.isEmpty
          ? null
          : AppConfig.googleClientSecret,
    ),
  );

  runApp(
    ProviderScope(
      overrides: [
        googleSignInProvider.overrideWithValue(googleSignIn),
      ],
      child: const MyApp(),
    ),
  );
}
