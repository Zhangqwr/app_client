import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';

class AccessoryCoverDataMock implements AccessoryCoverData {
  @override
  String? get rarityStr => '保密';

  @override
  String? get abrasionText => '建议丢弃';

  @override
  String get cover =>
      'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png';

  @override
  String? get qualityStr => '测试纪念品';
}
