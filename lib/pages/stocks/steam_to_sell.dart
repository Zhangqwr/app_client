import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

class SteamToSellPageModel extends ViewStateRefreshListModel<SteamInventory> {
  @override
  Future<List<SteamInventory>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getSteamInventoryApi();
    Response<PageSteamInventory> response = await api.getSteamInventory();
    if (response.statusCode == 200 && response.data!.code == 0) {
      return response.data!.items.asList();
    }
    return [];
  }
}

class SteamToSellPage extends StatefulWidget {
  const SteamToSellPage({Key? key}) : super(key: key);

  @override
  _SteamToSellPageState createState() => _SteamToSellPageState();
}

class _SteamToSellPageState extends State<SteamToSellPage> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
