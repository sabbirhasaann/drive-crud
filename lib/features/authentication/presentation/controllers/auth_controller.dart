import 'package:drive_crud/features/authentication/presentation/providers/auth_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/auth_repository.dart';
import '../state/auth_state.dart';

class AuthController extends Notifier<AuthState> {
  late final AuthRepository repository;
  bool _isRestoring = false;

  @override
  AuthState build() {
    repository = ref.read(authRepositoryProvider);
    Future.microtask(restoreSession);
    return AuthState(
      status: AuthStatus.restoring,
      user: null,
    );
  }

  Future<void> restoreSession() async {
    if (_isRestoring) return;
    _isRestoring = true;

    state = state.copyWith(
      status: AuthStatus.restoring,
      user: null,
    );

    try {
      final user = await repository.restoreSession();

      if (user != null) {
        state = AuthState(
          status: AuthStatus.authenticated,
          user: user,
        );

        print("Family name: ${user.familyName}");
      } else {
        state = state.copyWith(
          status: AuthStatus.unAuthenticated,
          user: null,
        );
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> signIn() async {
    try {
      final user = await repository.signIn();
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      );
    } catch (e) {
      print(e);
    }
  }

  Future<void> signOut() async {
    try {
      await repository.signOut();
      state = state.copyWith(
        status: AuthStatus.unAuthenticated,
        user: null,
      );
    } catch (e) {
      print(e);
    }
  }
}
