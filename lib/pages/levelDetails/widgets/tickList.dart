import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/tickItem.dart';
import 'package:cs2go_app/widgets/toast.dart';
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

class _Tick_listItemState extends State<Tick_listItem> {
  // 背包总数
  int totalInventory = 0;

  late ListBuilder<int> assets;

  // 局部刷新数据
  final ValueNotifier<int> selected_counter = ValueNotifier<int>(0);

  // 局部刷新数据
  void _incrementCounter(length) {
    selected_counter.value = length;
  }

  // 用于页面数据异步初始化
  late Future<BuiltList<SteamInventory>?>? _calculation;

  Future<BuiltList<SteamInventory>?> fetchGetSteamInventoryList() async {
    final api = getOpenapi().getSteamInventoryApi();
    Response<PageSteamInventory> resp = await api.getSteamInventory();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      totalInventory = resp.data!.items.length;
      return resp.data!.items;
    }
    return null;
  }

  Widget _builderWithValue(BuildContext context, int value, Widget) {
    return Padding(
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
            '（$value/$totalInventory）',
            style: TextStyle(
              color: Colours.ADColor("#666666"),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    _calculation = fetchGetSteamInventoryList();
    super.initState();
  }

  Widget build(BuildContext context) {
    return Column(
      children: [
        // Container(
        //   height: 480,
        //   child: Scaffold(
        //     body: FutureBuilder(
        //       future: _calculation,
        //       builder: (BuildContext context,
        //           AsyncSnapshot<BuiltList<SteamInventory>?> snapshot) {
        //         if (snapshot.connectionState == ConnectionState.none ||
        //             snapshot.connectionState == ConnectionState.waiting) {
        //           return Center(
        //             child: CircularProgressIndicator(
        //               color: AppColors.primaryYellow,
        //             ),
        //           );
        //         } else {
        //           if (snapshot.hasError) {
        //             return Center(
        //               child: Text('页面初始化错误'),
        //             );
        //           } else {
        //             return buildBody(context, snapshot.data);
        //           }
        //         }
        //       },
        //     ),
        //   ),
        // ),
        Expanded(
          child: Scaffold(
            body: FutureBuilder(
              future: _calculation,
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
            print(selected_counter.value);
            if (selected_counter.value <= 0) {
              toastInfo('请选中要供应的物品');
            } else {
              // 关闭弹框
              Navigator.pop(context);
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
            }
          },
        ),
      ],
    );
  }

  Widget buildBody(BuildContext context, data) {
    List matchingData = [];
    data.forEach(
      (item) => {
        if (item.name == widget.itemName)
          {
            matchingData.add(item),
          }
      },
    );
    print(matchingData);
    if (matchingData.length <= 0) {
      return Center(
        child: Text('暂无数据..'),
      );
    } else {
      totalInventory = matchingData.length;
      return Column(
        children: [
          // 我的库存
          ValueListenableBuilder<int>(
            builder: _builderWithValue,
            valueListenable: selected_counter,
          ),
          Expanded(
            child: ListView(
              children: [
                AlignedGridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: matchingData.length,
                  crossAxisCount: 2,
                  crossAxisSpacing: 9,
                  itemBuilder: (context, index) {
                    return TickItem(
                      data: matchingData[index],
                      callBack: (data) {
                        assets = data;
                        _incrementCounter(data.length);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      );
    }
  }
}
