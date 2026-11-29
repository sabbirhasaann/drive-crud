import 'package:drive_crud/core/providers/shared_preferences_provider.dart';
import 'package:drive_crud/core/services/shared_preference_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final sharedPreferenceServiceProvider = Provider<SharedPreferenceService>((
  ref,
) {
  final preferences = ref.watch(sharedPreferenceProvider);
  return SharedPreferenceService(preferences: preferences);
});
