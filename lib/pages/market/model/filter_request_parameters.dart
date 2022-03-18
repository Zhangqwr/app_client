import 'package:cs2go_app/pages/market/model/filter_selected_item_data.dart';
import 'package:cs2go_app/utils/flutter_log.dart';

// 磨损区间（筛选项对应的Key）
const String keyFilterExterior = 'test_exterior_value';
// 价格区间（筛选项对应的Key）
const String keyFilterPrice = 'price';
// 图案模板（筛选项对应的Key）
const String keyFilterPaintSeed = 'test_paint_seed';
// 印花（筛选项对应的Key）
const String keyFilterStickers = 'stickers';
// 布章（筛选项对应的Key）
const String keyFilterClothChapter = 'cloth_chapter';
// 名称（筛选项对应的Key）
const String keyFilterRename = 'rename';
// 物品（筛选项对应的Key）
const String keyFilterWeapon = 'weapon';
// 物品类型（筛选项对应的Key）
const String keyFilterType = 'type';
// 颜色（筛选项对应的Key）
const String keyColor = 'color';
// 武器品质（筛选项对应的Key）
const String keyRarity = 'rarity';
// 外观（筛选项对应的Key）
const String keyExterior = 'exterior';
// 类别（筛选项对应的Key）
const String keyQuality = 'quality';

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

  // int | 最低磨损
  String? minExterior;

  // int | 最高磨损
  String? maxExterior;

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

  // String | 名称：有改名、无改名（用0、1表示）
  String? rename;

  // String | 印花：有印花、无印花（用0、1表示）
  String? stickers;

  // String | 布章：有布章、无布章（用0、1表示）
  String? clothChapter;

  // String | 图案模板：数字（如果是多个，可以采用逗号拼接，当前仅支持搜索一个）
  String? paintSeed;

  String? itemSet;

  FilterRequestParameter();

  /// 根据筛选出来的Map对象，更新请求参数
  applyFilterParameter(Map<String, dynamic> parameter) {
    // Flog('本次筛选的参数${parameter}');
    for (var key in parameter.keys) {
      var value = parameter[key];
      switch (key) {
        // 价格区间
        case keyFilterPrice:
          if (value is FilterSelectedItemData) {
            FilterSelectedItemData? data = value;
            minPrice = data.minValue;
            maxPrice = data.maxValue;
          } else {
            minPrice = null;
            maxPrice = null;
          }
          break;
        // 磨损区间
        case keyFilterExterior:
          if (value is FilterSelectedItemData) {
            FilterSelectedItemData? data = value;
            minExterior = data.minValue;
            maxExterior = data.maxValue;
          } else {
            minExterior = null;
            maxExterior = null;
          }
          break;
          // 图案模板
        case keyFilterPaintSeed:
          if (value is FilterSelectedItemData) {
            FilterSelectedItemData? data = value;
            paintSeed = data.value;
          } else {
            paintSeed = null;
          }
          break;
        case keyExterior:
          exterior = value;
          break;
        case keyFilterType:
          type = value;
          break;
        case keyFilterWeapon:
          weapon = value;
          break;
        case keyQuality:
          quality = value;
          break;
        case keyRarity:
          rarity = value;
          break;
        case keyColor:
          color = value;
          break;
        case keyFilterRename:
          rename = value;
          break;
        case keyFilterStickers:
          stickers = value;
          break;
        case keyFilterClothChapter:
          clothChapter = value;
          break;
        default:
          Flog("未匹配到对应参数，需要检查对应key值配置$key、$value");
      }
    }

    print(999);
  }
}
