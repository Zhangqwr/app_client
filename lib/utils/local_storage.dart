import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static String keyWord = "key_word"; // 保存搜索关键字
  static String keyIntl = "key_intl"; // 保存当前语言环境 eg:zh,CN 或zh
  static String keyGuideFunction = "guide_function"; // 保存功能引导的key
  static String keySteamGame = "steam_game"; // 保存已选中的游戏

  static SharedPreferences? _sp;

  // 如果_sp已存在，直接返回，为null时创建
  static Future<SharedPreferences?> get sp async {
    _sp ??= await SharedPreferences.getInstance();
    return _sp;
  }

  static Future<bool> save(String key, String value) async {
    return (await sp)!.setString(key, value);
  }

  static dynamic get(String key) async {
    return (await sp)!.get(key);
  }

  static Future<bool> saveInt(String key, int value) async {
    return (await sp)!.setInt(key, value);
  }

  static Future<int?> getInt(String key) async {
    return (await sp)!.getInt(key);
  }

  static Future<bool> saveString(String key, String value) async {
    return (await sp)!.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    return (await sp)!.getString(key);
  }

  static Future<bool> saveStringList(String key, List<String> value) async {
    return (await sp)!.setStringList(key, value);
  }

  static Future<List<String>?> getStringList(String key) async {
    return (await sp)!.getStringList(key);
  }

  static Future<bool> remove(String key) async {
    return (await sp)!.remove(key);
  }
}
