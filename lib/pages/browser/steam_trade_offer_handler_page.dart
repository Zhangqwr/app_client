import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/steam_login_cookies_provider.dart';
import 'package:cs2go_app/pages/browser/listeners/log_listener.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookie_guard.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_trade_offer_robot.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';
import 'package:result_type/result_type.dart';

enum SteamTradeOfferHandlerFail {
  unauthorized,
}

/// /// steam报价自动处理
class SteamTradeOfferHandlerPage extends StatefulWidget with AppbarBuilder {
  const SteamTradeOfferHandlerPage({
    Key? key,
    required this.url,
    required this.visible,
    this.title,
  }) : super(key: key);

  final String url;

  final String? title;

  /// 是否可见
  final bool visible;

  @override
  State<SteamTradeOfferHandlerPage> createState() =>
      _SteamTradeOfferHandlerPageState();
}

class _SteamTradeOfferHandlerPageState
    extends State<SteamTradeOfferHandlerPage> {
  late final Widget _cachedBrowser = BrowserWidget(
    url: widget.url,
    dependencyProvider: BrowserDependencyProvider.reverseChain([
      SteamLoginCookiesProvider(),
    ]),
    listener: BrowserListener.chain([
      LogListener(),

      /// 需要登陆的，退出
      SteamCookieGuard(onGuard: _onSteamNotLogin),

      /// 接受报价过程，模拟各种点击状态
      SteamTradeOfferRobot(callback: _onTradeOfferHasResult),
    ]),
  );

  _onSteamNotLogin() {
    context.router.pop(Failure(SteamTradeOfferHandlerFail.unauthorized));
  }

  _onTradeOfferHasResult(Result<bool, Object> result) {
    if (result.isSuccess) {
      context.router.pop(Success(true));
    } else if (result.isFailure) {
      context.router.pop(Failure(result.failure));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      maintainState: true,
      child: Scaffold(
        appBar: widget.buildAppbar(context, widget.title),
        body: _cachedBrowser,
      ),
    );
  }
}
