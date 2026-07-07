import 'package:shared_preferences/shared_preferences.dart';

class LocalStoreService {
  const LocalStoreService();

  static const _stateKey = 'gate_companion_state';

  Future<String?> loadState() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_stateKey);
  }

  Future<void> saveState(String json) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_stateKey, json);
  }
}
