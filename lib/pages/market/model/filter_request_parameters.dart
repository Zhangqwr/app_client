import 'package:cs2go_app/pages/market/model/filter_selected_item_data.dart';
import 'package:cs2go_app/utils/flutter_log.dart';

// 排序
const String keyFilterOrderBy = 'order_by';
// 价格区间（筛选项对应的Key）
const String keyFilterPrice = 'price';
// 磨损区间（筛选项对应的Key）
const String keyFilterExterior = 'exterior_value';
// 图案模板（筛选项对应的Key）
const String keyFilterPaintSeed = 'paint_seed';
// 渐变区间（筛选项对应的Key）
const String keyFilterFadePhase = 'fade_phase';
// 印花（筛选项对应的Key）
const String keyFilterSticker = 'is_sticker';
// 布章（筛选项对应的Key）
const String keyFilterPatch = 'is_patch';
// 名称（筛选项对应的Key）
const String keyFilterRename = 'is_nameable';
// 物品类型（筛选项对应的Key）
const String keyFilterType = 'type';
// 武器品质（筛选项对应的Key）
const String keyRarity = 'rarity';
// 外观（筛选项对应的Key）
const String keyExterior = 'exterior';
// 类别（筛选项对应的Key）
const String keyQuality = 'quality';
// 收藏品
const String keyCollect = 'itemset';
// 款式
const String keyFilterPhase = 'phase';
// 英雄
const String keyFilterHero = 'hero';
// 槽位
const String keyFilterSlot = 'slot';

/// 全部筛选类型（没有包括的不做处理）
const allFilterKeys = [
  keyFilterPrice,
  keyFilterExterior,
  keyFilterPaintSeed,
  keyFilterSticker,
  keyFilterPatch,
  keyFilterRename,
  keyFilterType,
  keyRarity,
  keyExterior,
  keyQuality,
  keyCollect,
  keyFilterPhase,
  keyFilterHero,
  keyFilterSlot
];

/// 特殊筛选类型
const specialFilterKeys = [
  keyFilterPrice,
  keyFilterExterior,
  keyFilterPaintSeed,
  keyFilterFadePhase
];

/*
网络请求时物品列表筛选项参数
 */
// ignore_for_file: invalid_assignment
class FilterRequestParameter {
  // 请求我自己的物品
  bool? filterMine;

  // int | 排序方式 null/0:默认 1：价格升序 2:价格降序 3：折扣最大 4：折扣最小
  int? orderBy = 0;

  // int | 最低价
  String? minPrice;

  // int | 最高价
  String? maxPrice;

  // int | 最低磨损
  String? minExterior;

  // int | 最高磨损
  String? maxExterior;

  // 渐变区间（最低）
  String? minFadePhase;

  // 渐变区间（最高）
  String? maxFadePhase;

  // String | 武器类型：手枪、匕首、步枪等
  String? type;

  // String | 类别：普通、纪念品、StatTrak™等
  String? quality;

  // String | 外观：崭新出厂，略有磨损等（多选用,隔开）
  String? exterior;

  // String | 武器品质：违禁、隐秘、保密、受限等（多选用,隔开）
  String? rarity;

  // String | 搜索关键字
  String? keyword;

  // String | 名称：有改名、无改名（用0、1表示）
  String? rename;

  // String | 印花：有印花、无印花（用0、1表示）
  String? stickers;

  // String | 布章：有布章、无布章（用0、1表示）
  String? clothChapter;

  // String | 图案模板：数字（如果是多个，可以采用逗号拼接，当前仅支持搜索一个）
  int? paintSeed;

  String? itemSet;

  // String | 款式
  String? phase;

  // String | 英雄
  String? hero;

  // String | 槽位
  String? slot;

  FilterRequestParameter();

  /// 根据筛选出来的Map对象，更新请求参数
  applyFilterParameter(Map<String, dynamic> parameter) {
    Log.d('本次筛选的参数$parameter');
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
        // 渐变区间
        case keyFilterFadePhase:
          if (value is FilterSelectedItemData) {
            FilterSelectedItemData? data = value;
            minFadePhase = data.minValue;
            maxFadePhase = data.maxValue;
          } else {
            minFadePhase = null;
            maxFadePhase = null;
          }
          break;
        // 图案模板
        case keyFilterPaintSeed:
          if (value is FilterSelectedItemData) {
            FilterSelectedItemData? data = value;
            paintSeed = int.tryParse(data.value ?? '');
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
        case keyQuality:
          quality = value;
          break;
        case keyRarity:
          rarity = value;
          break;
        case keyFilterRename:
          rename = value;
          break;
        case keyFilterSticker:
          stickers = value;
          break;
        case keyFilterPatch:
          clothChapter = value;
          break;
        case keyCollect:
          itemSet = value;
          break;
        case keyFilterPhase:
          phase = value;
          break;
        case keyFilterHero:
          hero = value;
          break;
        case keyFilterSlot:
          slot = value;
          break;
        default:
          Log.d("未匹配到对应参数，需要检查对应key值配置$key、$value");
      }
    }
  }
}
