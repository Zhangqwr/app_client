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
    return SteamInventoryPicker();
  }
}
