import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/models/view_model/user_steam.dart';
import 'package:cs2go_app/pages/stocks/update_steam.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_picker.dart';
import 'package:flutter/material.dart';

enum SteamToSellPageState { busy, invalidSteam, picker }

class SteamToSellPage extends StatelessWidget {
  const SteamToSellPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (UserModel().isBindSteam) {
      return SteamInventoryPicker();
    }
    return const UpdateSteam();
  }
}
