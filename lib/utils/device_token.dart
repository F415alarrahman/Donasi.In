import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class DeviceToken {
  static const String _key = "device_token";

  /// Ambil device_token dari SharedPreferences.
  /// Kalau belum ada, buat UUID baru lalu simpan.
  static Future<String> getOrCreate() async {
    final sp = await SharedPreferences.getInstance();
    final existing = sp.getString(_key);

    if (existing != null && existing.isNotEmpty) {
      return existing;
    }

    final token = const Uuid().v4();
    await sp.setString(_key, token);
    return token;
  }

  /// Kalau mau reset (jarang dipakai)
  static Future<void> clear() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_key);
  }
}
