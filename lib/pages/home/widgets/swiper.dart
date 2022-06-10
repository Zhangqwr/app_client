import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper/flutter_swiper.dart';
import 'package:flutter_swiper/flutter_swiper.dart' as swiper_ui;
import 'package:openapi/openapi.dart' as swiper_model;
import 'package:url_launcher/url_launcher.dart';

typedef SuggestionMarketListCallback = Function();

/// 首页轮播图
class SwiperPage extends StatefulWidget {
  const SwiperPage({Key? key, required this.data}) : super(key: key);

  final List<swiper_model.Swiper> data;

  @override
  State<SwiperPage> createState() => _SwiperPageState();
}

class _SwiperPageState extends State<SwiperPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 375.0 / 160.0,
      child: swiper_ui.Swiper(
        autoplayDelay: 5000,
        itemBuilder: (BuildContext context, int index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(6), // 圆角半径
            child: Container(
              margin: const EdgeInsets.only(
                left: Dimens.gap15,
                right: Dimens.gap15,
              ),
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                image: DecorationImage(
                  image: Assets.images.home.swiperPascalCase.toImageProvider,
                  fit: BoxFit.cover,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6), // 圆角半径
                child: NetImage(
                  fit: BoxFit.cover,
                  url: widget.data[index].imageUrl.toString(),
                ),
              )
            ),
          );
        },
        itemCount: widget.data.length,
        autoplay: true,
        pagination: const SwiperPagination(
          margin: EdgeInsets.all(5.0),
          builder: DotSwiperPaginationBuilder(
            color: Color(0x66000000),
            activeColor: AppColors.primaryYellow,
            space: 8,
            size: 4,
            activeSize: 6,
          ),
        ),
        // viewportFraction: 0.8,
        // scale: 0.9,
        onTap: (index) {
          // NavigatorUtils.push(
          //   context,
          //   BrowserPageRoute(
          //     url: 'http://192.168.1.101:4399/activity/luck-draw',
          //   ),
          // );
          // return;
          // context.router.push(SteamApiKeyPageRoute());
          // SteamUtils.gotoSteamLogin(context);
          // return;
          EventTrackerHome.clickHomeBanner(index);
          // windowOpen 跳转外部链接
          // 单纯的http或者https  跳转app内部webView
          // /开够的跳转app内部页面
          final urlLink = widget.data[index].jumpTo;
          if (urlLink == null) {
            return;
          }

          /// 页面类型的处理
          final handled = PageSwitcher(context).switchByStringMessage(urlLink);
          if (handled) {
            return;
          }

          /// TODO: 其他类型的处理

          // 判断是否有windowOpen参数
          Uri u = Uri.parse(urlLink);
          var windowOpen = u.queryParameters['window'];
          // 判断链接里面是否有http https ://
          RegExp exp = RegExp(r'(http|ftp|https)://?');
          var matches = exp.hasMatch(urlLink);
          // 判断 / 在字符串的第几位
          var str = urlLink.indexOf('/');
          if (windowOpen != null && matches && str != 0) {
            // 跳转外部链接
            launch(urlLink);
          } else if (windowOpen == null && matches && str != 0) {
            // 跳转内部 webView 链接
            String url = urlLink;
            NavigatorUtils.push(
              context,
              BrowserPageRoute(
                url: url,
              ),
            );
          } else if (windowOpen == null && !matches && str == 0) {
            // 跳转内部app页面
            NavigatorUtils.pushNamed(context, urlLink);
          } else {
            // 常用第三方APP 的url scheme  参考地址：https://juejin.cn/post/6899680984254382093
            // 微信
            launch('weixin://');
            // 支付宝
            launch('alipays://');
            // QQ斗地主
            launch('tencent382://');
          }
        },
      ),
    );
  }
}
