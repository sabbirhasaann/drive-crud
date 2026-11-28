import 'package:drive_crud/features/authentication/presentation/providers/auth_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignInScreen extends ConsumerWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.read(authControllerProvider.notifier);

    return Scaffold(
      body: Center(
        child: Row(
          mainAxisSize: .min,
          children: [
            FilledButton(
              onPressed: () {
                repository.signIn();
              },
              child: const Text('Sign in with Google'),
            ),

            const SizedBox(
              width: 20,
            ),
          ],
        ),
      ),
    );
  }
}
