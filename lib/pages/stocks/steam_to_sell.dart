import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/models/view_model/user_steam.dart';
import 'package:cs2go_app/pages/stocks/update_steam.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_picker.dart';
import 'package:flutter/material.dart';

enum SteamToSellPageState { busy, invalidSteam, picker }

class SteamToSellPage extends StatelessWidget {
  SteamToSellPage({Key? key}) : super(key: key) {}
  // final Stream<SteamToSellPageState> _stream =
  //     Stream.value(SteamToSellPageState.busy);

  Stream<SteamToSellPageState> _stream() async* {}

  @override
  Widget build(BuildContext context) {
    if (UserModel().isBindSteam) {
      return SteamInventoryPicker();
    }
    return UpdateSteam();
  }

  Widget _builder(
      BuildContext context, AsyncSnapshot<SteamToSellPageState> snapshot) {
    if (snapshot.data != null) {
      switch (snapshot.data) {
        case SteamToSellPageState.busy:
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primaryYellow,
            ),
          );
        case SteamToSellPageState.invalidSteam:
          return UpdateSteam();
        case SteamToSellPageState.picker:
          return SteamInventoryPicker();
      }
    }
    return Container();
  }
}
