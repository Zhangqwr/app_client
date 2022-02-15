import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/jewelryDetails/widgets/tickItem.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';

class Tick_listItem extends StatefulWidget {
  Tick_listItem({Key? key, required this.itemName, required this.id})
      : super(key: key);
  final String itemName;
  final int id;

  @override
  _Tick_listItemState createState() => _Tick_listItemState();
}

Future<BuiltList<SteamInventory>?> fetchGetSteamInventoryList() async {
  final api = getOpenapi().getSteamInventoryApi();
  Response<PageSteamInventory> resp = await api.getSteamInventory();
  if (resp.statusCode == 200 && resp.data!.code == 0) {
    return resp.data!.items;
  }
  return null;
}

class _Tick_listItemState extends State<Tick_listItem> {
  // 背包总数
  int totalInventory = 0;

  late ListBuilder<int> assets;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '我的库存',
                style: TextStyle(
                  color: Colours.titleFontWeightBold,
                  fontWeight: FontWeight.w500,
                  fontSize: 17,
                ),
              ),
              Text(
                '（0/${totalInventory}）',
                style: TextStyle(
                  color: Colours.ADColor("#666666"),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 440,
          child: Scaffold(
            body: FutureBuilder(
              future: fetchGetSteamInventoryList(),
              builder: (BuildContext context,
                  AsyncSnapshot<BuiltList<SteamInventory>?> snapshot) {
                if (snapshot.connectionState == ConnectionState.none ||
                    snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryYellow,
                    ),
                  );
                } else {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text('页面初始化错误'),
                    );
                  } else {
                    totalInventory = snapshot.data!.length;
                    return buildBody(context, snapshot.data);
                  }
                }
              },
            ),
          ),
        ),
        YellowButtonWidget(
          text: '供应',
          width: double.infinity,
          onPressed: () async {
            final api = getOpenapi().getWantedApi();
            Response<PackBool> resp = await api.supplyWanted(
              wantedSupplyParams: WantedSupplyParams(
                (b) => b
                  ..wantedId = widget.id
                  ..assets = assets,
              ),
            );
            if (resp.statusCode == 200 && resp.data!.code == 0) {
              print(resp);
            }
          },
        ),
      ],
    );
  }

  Widget buildBody(BuildContext context, data) {
    if (data.length <= 0) {
      return Text('暂无数据');
    }
    return ListView(
      children: [
        AlignedGridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: data.length,
          crossAxisCount: 2,
          crossAxisSpacing: 9,
          itemBuilder: (context, index) {
            return TickItem(
              data: data[index],
              callBack: (data) {
                assets = data;
              },
            );
          },
        ),
      ],
    );
  }
}
