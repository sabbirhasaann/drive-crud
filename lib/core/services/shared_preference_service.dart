import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceService {
  final SharedPreferencesAsync preferences;

  SharedPreferenceService({
    required this.preferences,
  });

  Future<void> setString(String key, String value) async {
    try {
      await preferences.setString(key, value);
    } catch (e) {
      print(e);
    }
  }

  Future<String?> getStrings(String key) async {
    try {
      final String? result = await preferences.getString(key);
      return result;
    } catch (e) {
      print(e);
    }
    return null;
  }
}
