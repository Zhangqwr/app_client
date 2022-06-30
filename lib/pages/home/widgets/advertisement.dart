import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart' as openapi;

/// 饰品目录、热门推荐入口卡片
class AdvertisementPage extends StatefulWidget {
  const AdvertisementPage({Key? key, required this.data}) : super(key: key);
  final List<openapi.Swiper> data;

  @override
  State<AdvertisementPage> createState() => _AdvertisementPageState();
}

class _AdvertisementPageState extends State<AdvertisementPage> {
  @override
  Widget build(BuildContext context) {
    final height =
        (MediaQuery.of(context).size.width - Dimens.screenPadding * 2) *
            (149 / 694);
    openapi.Swiper? leftData;
    openapi.Swiper? rightData;
    try {
      leftData = widget.data[0];
      rightData = widget.data[1];
    } catch (e) {}
    if (leftData == null || rightData == null) {
      return Container();
    }

    final String bgImgUrl = leftData.imageUrl ?? rightData.imageUrl ?? "";

    return Container(
        height: height,
        margin: const EdgeInsets.only(
            top: 5, left: Dimens.screenPadding, right: Dimens.screenPadding),
        child: Stack(
          children: [
            NetImage(
              url: bgImgUrl,
              fit: BoxFit.fill,
            ),
            Flex(
              direction: Axis.horizontal,
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: () {
                      final urlLink = leftData!.jumpTo;
                      if (urlLink == null || urlLink == "null") {
                        return;
                      }
                      PageSwitcher(context).switchByStringMessage(urlLink);
                      // 选中商城页面
                      // if (UserModel.isLogin()) {
                      //   eventBusUtil
                      //       .emit(TabBarSelectChangeEvent(RouteName.mallTab));
                      // } else {
                      //   NavigatorUtils.pushNamed(context, RouteName.login);
                      // }
                    },
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: () {
                      final urlLink = rightData!.jumpTo;
                      if (urlLink == null || urlLink == "null") {
                        return;
                      }
                      PageSwitcher(context).switchByStringMessage(urlLink);
                    },
                  ),
                ),
              ],
            )
          ],
        )
        // child: Flex(
        //   direction: Axis.horizontal,
        //   children: <Widget>[
        //     Expanded(
        //       flex: 1,
        //       child: InkWell(
        //         onTap: () {
        //           // 选中商城页面
        //           if (UserModel.isLogin()) {
        //             eventBusUtil.emit(TabBarSelectChangeEvent(RouteName.mallTab));
        //           } else {
        //             NavigatorUtils.pushNamed(context, RouteName.login);
        //           }
        //         },
        //       ),
        //     ),
        //     Expanded(
        //       flex: 1,
        //       child: InkWell(
        //         onTap: () {
        //           // 跳转网页抽奖页面
        //           final url = Env.envConfig.webBaseUrl + "/activity/luck-draw";
        //           NavigatorUtils.push(
        //             context,
        //             BrowserPageRoute(
        //               url: url,
        //             ),
        //           );
        //         },
        //       ),
        //     ),
        //   ],
        // ),
        );
  }
}
