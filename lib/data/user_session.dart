import 'package:shared_preferences/shared_preferences.dart';

/// Simple session store backed by SharedPreferences.
/// Only the user's id is kept locally - everything else (name, email,
/// picture) is always fetched fresh from the server via getprofile.php,
/// so the app never shows stale data after an edit.
class UserSession {
  static const _keyUserId = 'user_id';

  /// Saves the logged-in user's id. Both names are kept so existing
  /// calls to either `saveUserId` or `setUserId` keep working.
  static Future<void> saveUserId(int id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyUserId, id);
  }

  static Future<void> setUserId(int id) => saveUserId(id);

  static Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUserId);
  }

  static Future<bool> isLoggedIn() async {
    final id = await getUserId();
    return id != null;
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
  }
}
