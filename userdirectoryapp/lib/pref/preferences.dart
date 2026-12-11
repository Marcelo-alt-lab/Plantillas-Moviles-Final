import 'package:shared_preferences/shared_preferences.dart';

class Preferences {
  static const String _keyTotalItems = 'total_items';

  static Future<void> saveTotalItems(int total) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyTotalItems, total);
  }

  static Future<int> getTotalItems() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyTotalItems) ?? 0;
  }
}
