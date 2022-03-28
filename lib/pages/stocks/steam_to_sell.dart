import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_picker.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:flutter/material.dart';

class SteamToSellPage extends StatefulWidget {
  const SteamToSellPage({Key? key}) : super(key: key);

  @override
  State<SteamToSellPage> createState() => _SteamToSellPageState();
}

class _SteamToSellPageState extends State<SteamToSellPage> {
  @override
  void initState() {
    super.initState();

    RequirementLocalChecker.only(context, items: [
      RequirementItem.steamInventoryPublic,
    ]).check();
  }

  @override
  Widget build(BuildContext context) {
    var padding = MediaQuery.of(context).padding;
    return SteamInventoryPicker(
      padding: EdgeInsets.only(
        left: Dimens.gap15,
        right: Dimens.gap15,
        bottom: padding.bottom > 0 ? padding.bottom : Dimens.gap15,
      ),
    );
  }
}
