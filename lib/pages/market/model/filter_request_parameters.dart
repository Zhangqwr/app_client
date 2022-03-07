import 'package:cs2go_app/utils/flutter_log.dart';

/*
网络请求时物品列表筛选项参数
 */
// ignore_for_file: invalid_assignment
class FilterRequestParameter {
  // 请求我自己的物品
  bool? filterMine;

  // int | 排序方式 null/0:默认 1：价格升序 2:价格降序 3：折扣最大 4：折扣最小
  int? orderBy;

  // int | 最低价
  String? minPrice;

  // int | 最高价
  String? maxPrice;

  // String | 武器类型：手枪、匕首、步枪等
  String? type;

  // String | 武器类型（二级）：刺刀、蝴蝶刀、沙漠之鹰、运动手套等
  String? weapon;

  // String | 类别：普通、纪念品、StatTrak™等
  String? quality;

  // String | 外观：崭新出厂，略有磨损等（多选用,隔开）
  String? exterior;

  // String | 武器品质：违禁、隐秘、保密、受限等（多选用,隔开）
  String? rarity;

  // String | 颜色：红、蓝、绿等
  String? color;

  // String | 搜索关键字
  String? keyword;

  String? itemSet;

  FilterRequestParameter();

  /// 根据筛选出来的Map对象，更新请求参数
  applyFilterParameter(Map parameter) {
    // Flog('本次筛选的参数${parameter}');
    for (var element in parameter.keys) {
      switch (element) {
        case "minPrice":
          minPrice = parameter[element];
          break;
        case "maxPrice":
          maxPrice = parameter[element];
          break;
        case "type":
          type = parameter[element];
          break;
        case "weapon":
          weapon = parameter[element];
          break;
        case "quality":
          quality = parameter[element];
          break;
        case "exterior":
          exterior = parameter[element];
          break;
        case "rarity":
          rarity = parameter[element];
          break;
        case "color":
          color = parameter[element];
          break;
        default:
          Flog("未匹配到对应参数，需要检查对应key值配置$element");
      }
    }
  }
}
