import 'package:drive_crud/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:drive_crud/features/authentication/domain/repositories/auth_repository.dart';
import 'package:drive_crud/features/authentication/presentation/providers/auth_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authService = ref.watch(authServiceProvider);

  return AuthRepositoryImpl(
    authService: authService,
  );
});
