import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';

/// steam 交易链接更新页面
class SteamUpdateTradeOfferPage extends StatefulWidget {
  const SteamUpdateTradeOfferPage({
    Key? key,
    required this.userId,
  }) : super(key: key);

  final String userId;

  @override
  State<SteamUpdateTradeOfferPage> createState() =>
      _SteamUpdateTradeOfferPageState();
}

class _SteamUpdateTradeOfferPageState extends State<SteamUpdateTradeOfferPage> {
  String get _url =>
      "https://steamcommunity.com/profiles/${widget.userId}/tradeoffers/privacy";
  @override
  Widget build(BuildContext context) {
    return BrowserWidget(
      url: _url,
    );
  }
}
