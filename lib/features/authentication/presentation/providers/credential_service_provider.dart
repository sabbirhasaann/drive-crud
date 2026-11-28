import 'package:drive_crud/features/authentication/data/services/google_credential_service.dart';
import 'package:drive_crud/features/authentication/domain/services/credential_service.dart';
import 'package:drive_crud/features/authentication/presentation/providers/secure_storage_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final credentialServiceProvider = Provider<CredentialService>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return GoogleCredentialService(storage: storage);
});
