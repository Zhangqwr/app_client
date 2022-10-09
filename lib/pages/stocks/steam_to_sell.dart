import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_picker.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:flutter/material.dart';

/// 从Steam上架页面
class SteamToSellPage extends StatefulWidget {
  const SteamToSellPage({Key? key}) : super(key: key);

  @override
  State<SteamToSellPage> createState() => _SteamToSellPageState();
}

class _SteamToSellPageState extends State<SteamToSellPage> {
  @override
  void initState() {
    super.initState();

    final checker = RequirementChecker.only(items: [
      RequirementItem.steamInventoryPublic,
    ]);
    checker.check().then((value) {
      if (value == null) {
        return;
      }
      value.process(context, BusinessTypeEnum.sell);
    });
  }

  @override
  Widget build(BuildContext context) {
    var padding = MediaQuery.of(context).padding;
    return SteamInventoryPicker(
      padding: EdgeInsets.only(
        left: Dimens.screenPadding,
        right: Dimens.screenPadding,
        bottom: padding.bottom > 0 ? padding.bottom : Dimens.gap15,
      ),
    );
  }
}
