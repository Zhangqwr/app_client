import 'package:cs2go_app/pages/stocks/update_steam.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_picker.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:flutter/material.dart';

enum SteamToSellPageState { busy, invalidSteam, picker }

class SteamToSellPage extends StatelessWidget {
  const SteamToSellPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // if (defaultUserModel.isBindSteam) {
    //   return SteamInventoryPicker();
    // }
    // return const UpdateSteam();

    return FutureBuilder<bool>(
      future:
          RequirementLocalChecker.steam(context, enableDialog: false).check(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.done) {
          if (snap.hasData) {
            final valid = snap.data!;
            return valid ? SteamInventoryPicker() : const UpdateSteam();
          }
          return showPlaceholderError();
        }
        return showPlaceholderLoading();
      },
    );
  }
}
