import 'package:drive_crud/features/authentication/presentation/providers/credential_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/api_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  final credential = ref.watch(credentialServiceProvider);

  return ApiClient(
    credential: credential,
  );
});
