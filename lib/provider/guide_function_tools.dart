import 'package:cs2go_app/utils/local_storage.dart';

/// 保存引导key的工具类
class GuideFunctionTools {
  static String keySpuListClickOpenDetail =
      "keySpuListClickOpenDetail"; // 在售页列表点击第一个打开详情
  static String keySkuClick3DAnalysis = "keySkuClick3DAnalysis"; // 详情页点击3D解析
  static String keySkuClick3DLook = "keySkuClick3DLook"; // 详情页点击3D查看
  static String keySkuClick2DLook = "keySkuClick2DLook"; // 详情页点击2D查看

  /// 对应的key列表
  List<String> keyList = [];

  GuideFunctionTools() {
    _getKeyword();
  }

  /// 读取历史记录
  void _getKeyword() async {
    try {
      var keywords =
          await LocalStorage.getStringList(LocalStorage.keyGuideFunction);
      if (keywords != null && keywords.isNotEmpty) {
        var reversed = keywords.reversed.toList();
        keyList = reversed;
      } else {
        keyList = [];
      }
    } catch (_) {}
  }

  /// 存储已经展示的引导对应的key
  void saveKey(String? key) {
    if (key == null) {
      return;
    }
    try {
      if (!keyList.contains(key)) {
        keyList.add(key);
      }
      LocalStorage.saveStringList(LocalStorage.keyGuideFunction, keyList);
    } catch (_) {}
  }

  /// 当前引导是否需要展示
  bool guideShouldShow(String? key) {
    if (key == null) {
      return false;
    }
    return !keyList.contains(key);
  }
}
