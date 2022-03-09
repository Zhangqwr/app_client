import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/tickItem.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';

class Tick_listItem extends StatefulWidget {
  const Tick_listItem({
    Key? key,
    required this.marketHashName,
    required this.id,
    required this.callBack,
  }) : super(key: key);

  final String marketHashName;
  final int id;
  final Function callBack;

  @override
  _Tick_listItemState createState() => _Tick_listItemState();
}

class _Tick_listItemState extends State<Tick_listItem> {
  // 背包总数
  int totalInventory = 0;

  late List<int> assets;

  // 局部刷新数据
  final ValueNotifier<int> selected_counter = ValueNotifier<int>(0);

  // 局部刷新数据
  void _incrementCounter(int length) {
    selected_counter.value = length;
  }

  // 用于页面数据异步初始化
  late Future<List<SteamInventory>>? _calculation;

  Future<List<SteamInventory>> fetchGetSteamInventoryList() async {
    final api = getOpenapi().getSteamInventoryApi();
    Response<PageSteamInventory> resp =
        await api.getSteamInventory(marketHashName: widget.marketHashName);
    // await api.getSteamInventory(marketHashName: widget.marketHashName);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      totalInventory = resp.data!.items.length;
      return resp.data!.items.asList();
    }
    return [];
  }

  Widget _builderWithValue(BuildContext context, int value, Widget) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text(
            '我的库存',
            style: TextStyle(
              color: AppColors.titleFontWeightBold,
              fontWeight: FontWeight.w500,
              fontSize: 17,
            ),
          ),
          Text(
            '（$value/$totalInventory）',
            style: TextStyle(
              color: AppColors.fromHex("#666666"),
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Scaffold(
            body: FutureBuilder<List<SteamInventory>>(
              future: _calculation,
              builder: (BuildContext context,
                  AsyncSnapshot<List<SteamInventory>?> snapshot) {
                if (snapshot.connectionState == ConnectionState.none ||
                    snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryYellow,
                    ),
                  );
                } else {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('页面初始化错误'),
                    );
                  } else {
                    return buildBody(context, snapshot.data!);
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
            if (selected_counter.value <= 0) {
              toastInfo('请选中要供应的物品');
            } else {
              // Navigator.pop(context, false);
              AppDialog(
                barrierDismissible: false,
                title: '确认供应',
                contentWidgets: [
                  Row(
                    children: [
                      _buildConfirmTitle('数量'),
                      Spacer(),
                      RichText(
                        text: TextSpan(
                          children: '{${selected_counter.value}} 件'
                              .toRichTextChildren(),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _buildConfirmTitle('手续费'),
                      Spacer(),
                      RichText(
                        text: TextSpan(
                          children: '{${selected_counter.value}} 元'
                              .toRichTextChildren(),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _buildConfirmTitle('实际收入'),
                      Spacer(),
                      RichText(
                        text: TextSpan(
                          children: '{${selected_counter.value}} 元'
                              .toRichTextChildren(),
                        ),
                      ),
                    ],
                  ),
                ],
                actions: [
                  AppDialogAction.cancel(
                    title: '取消',
                    onTap: () {
                      Navigator.pop(context, false);
                    },
                  ),
                  AppDialogAction.confirm(
                    title: '确认供应',
                    onTap: () async {
                      final api = getOpenapi().getWantedApi();
                      Response<PackBool> resp = await api.supplyWanted(
                        wantedSupplyParams: WantedSupplyParams(
                          (b) => b
                            ..wantedId = widget.id
                            ..assets = ListBuilder<int>(assets),
                        ),
                      );
                      if (resp.statusCode == 200 && resp.data!.code == 0) {
                        toastInfo('供应成功');
                        Navigator.pop(context, false);
                        widget.callBack();
                      }
                    },
                  ),
                ],
              ).present(context);
            }
          },
        ),
      ],
    );
  }

  Widget buildBody(BuildContext context, List<SteamInventory> data) {
    final matchingData = data
        .where((element) => element.marketHashName == widget.marketHashName)
        .toList(growable: false);
    if (matchingData.isEmpty) {
      return const Center(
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
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: matchingData.length,
                  crossAxisCount: 2,
                  crossAxisSpacing: 9,
                  itemBuilder: (context, index) {
                    return TickItem(
                      tickItemData: matchingData[index],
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

  /// 构建确认条目的标题。如数量、手续费、实际收入
  Widget _buildConfirmTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 12,
        color: Color(0xFF333333),
        height: 1.5,
      ),
    );
  }
}
