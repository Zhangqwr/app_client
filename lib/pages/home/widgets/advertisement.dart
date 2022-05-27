import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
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
                // 选中商城页面
                if (UserModel.isLogin()) {
                  eventBusUtil.emit(TabBarSelectChangeEvent(RouteName.mallTab));
                } else {
                  NavigatorUtils.pushNamed(context, RouteName.login);
                }
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: InkWell(
              onTap: () {
                // 跳转网页抽奖页面
                final url = Env.envConfig.webBaseUrl + "/activity/luck-draw";
                NavigatorUtils.push(
                  context,
                  BrowserPageRoute(
                    url: url,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 获取引导视图
  AssetImage getGuideImage() {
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
    return result.toImageProvider;
  }
}
