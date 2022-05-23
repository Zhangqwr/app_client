import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/material.dart';

/// 饰品目录、热门推荐入口卡片
class AdvertisementPage extends StatefulWidget {
  const AdvertisementPage({Key? key}) : super(key: key);

  @override
  State<AdvertisementPage> createState() => _AdvertisementPageState();
}

class _AdvertisementPageState extends State<AdvertisementPage> {
  @override
  Widget build(BuildContext context) {
    final height =
        (MediaQuery.of(context).size.width - Dimens.screenPadding * 2) *
            (150 / 694);

    return Container(
      height: height,
      margin: const EdgeInsets.only(
          top: 5, left: Dimens.screenPadding, right: Dimens.screenPadding),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: getGuideImage(),
          fit: BoxFit.fill,
        ),
      ),
      child: Flex(
        direction: Axis.horizontal,
        children: <Widget>[
          Expanded(
            flex: 1,
            child: InkWell(
              onTap: () {
                Log.d("精选饰品");
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: InkWell(
              onTap: () {
                Log.d("热门推荐");
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 获取引导视图
  AssetGenImage getGuideImage() {
    // 默认使用英文
    AssetGenImage result = Assets.images.fitLanguage.homeCarefullyRecommendTh;
    switch (currentLocale.localeEnum) {
      case SupportedLocales.zh:
        result = Assets.images.fitLanguage.homeCarefullyRecommendZh;
        break;
      case SupportedLocales.th:
        result = Assets.images.fitLanguage.homeCarefullyRecommendTh;
        break;
    }
    // result = Assets.images.fitLanguage.guideProcessSellEn;
    return result;
  }
}
