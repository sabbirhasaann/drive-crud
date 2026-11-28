import 'package:drive_crud/features/authentication/presentation/providers/auth_controller_provider.dart';
import 'package:drive_crud/features/authentication/presentation/screens/home_screen.dart';
import 'package:drive_crud/features/authentication/presentation/state/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/authentication/presentation/screens/sign_in_screen.dart';
import '../../features/authentication/presentation/screens/splash_screen.dart';

import 'app_routes.dart';

final _routerRefreshNotifier = ValueNotifier<AuthStatus>(AuthStatus.restoring);

final appRouterProvider = Provider<GoRouter>((ref) {
  ref.listen<AuthState>(
    authControllerProvider,
    (_, next) => _routerRefreshNotifier.value = next.status,
    fireImmediately: true,
  );

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: _routerRefreshNotifier,
    redirect: (context, state) {
      final status = ref.read(authControllerProvider).status;
      final location = state.matchedLocation;

      if (status == AuthStatus.restoring) {
        return location == AppRoutes.splash ? null : AppRoutes.splash;
      }

      if (status == AuthStatus.unAuthenticated) {
        return location == AppRoutes.signIn ? null : AppRoutes.signIn;
      }

      // AuthStatus.authenticated
      if (location == AppRoutes.signIn || location == AppRoutes.splash) {
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) {
          return SplashScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) {
          return SignInScreen();
        },
      ),

      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) {
          return HomeScreen();
        },
      ),
    ],
  );
});
