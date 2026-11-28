import 'package:drive_crud/features/authentication/presentation/controllers/auth_controller.dart';
import 'package:drive_crud/features/authentication/presentation/state/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
