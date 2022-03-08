import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/ready_want_page.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/modal_bottom_sheet.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class WantToBuyModel extends ViewStateRefreshListModel<Wanted> {
  @override
  int? itemId;

  WantToBuyModel({this.itemId});

  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getWantedApi();
    Response<PageWanted> resp = await api.openWanted(itemId: itemId, size: 10);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.toList();
    }
    return [];
  }
}

class wantToBuy extends StatefulWidget {
  const wantToBuy(
      {Key? key, required this.itemId, required this.marketHashName})
      : super(key: key);

  final int itemId;

  final String marketHashName;

  @override
  _wantToBuyState createState() => _wantToBuyState();
}

class _wantToBuyState extends State<wantToBuy> {
  late WantToBuyModel _model;

  @override
  void initState() {
    super.initState();
    _model = WantToBuyModel(itemId: widget.itemId);
  }

  _presentConformSellDialog(List<SteamInventoryWrapper> items) {
    AppDialog(
      barrierDismissible: false,
      title: '确认供应',
      contentWidgets: [
        AppDialogStatisticItem(
          title: '数量',
          detail: '{${items.length}} 件',
        ),
        AppDialogStatisticItem(
          title: '手续费',
          detail:
              '{${items.map((e) => e.price).reduce((value, element) => value + element) * 0.025}} 元',
        ),
        AppDialogStatisticItem(
          title: '实际收入',
          detail:
              '{${items.map((e) => e.price).reduce((value, element) => value + element) * 0.975}} 元',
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
            try {
              final api = getOpenapi().getWantedApi();
              Response<PackBool> resp = await api.supplyWanted(
                wantedSupplyParams: WantedSupplyParams(
                  (b) => b
                    ..wantedId = widget.itemId
                    ..assets = ListBuilder<int>(items.map((e) => e.assetId)),
                ),
              );
              if (!resp.isSuccess) {
                toastInfo(resp.statusMessage ?? '未知网络错误');
                return;
              }
              if (resp.data!.code != 0) {
                toastInfo(resp.data!.msg ?? '未知服务器错误');
                return;
              }
              Navigator.pop(context, false);
              toastInfo('供应成功');
            } catch (e) {
              toastInfo(e.toString());
            }
          },
        ),
      ],
    ).present(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Scaffold(
            body: ProviderWidget<WantToBuyModel>(
              builder: buildBody,
              model: _model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildBody(context, _model, null),
            ),
          ),
        )
      ],
    );
  }

  Widget buildBody(BuildContext context, WantToBuyModel _model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding: const EdgeInsets.all(10.0),
          itemCount: _model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            Wanted item = _model.list[index];
            return buildNode(context, item);
          },
        );
      },
      itemCount: _model.list.length,
      stateModel: _model,
      controller: _model.refreshController,
      onRefresh: _model.refresh,
      onLoading: _model.loadMore,
    );
  }

  Widget buildNode(BuildContext context, Wanted item) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                    image: DecorationImage(
                      image: ExactAssetImage(Assets.images.itemBg.path),
                      fit: BoxFit.fill,
                    ),
                  ),
                  height: 74,
                  width: 103,
                  alignment: Alignment.center,
                  child: NetImage(
                    height: 60,
                    url: SteamUtils.buildImage(
                      withToken: item.itemIcon ?? item.itemIcon ?? '',
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          '￥' + item.unitPrice.toString(),
                          style: const TextStyle(
                            color: Color(0xFFFFBB34),
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            Row(
              children: [
                Text(
                  'x ${item.remainNum.toString()}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 15),
                  child: myOperatingState(
                    item.accountId,
                    item,
                  ),
                ),
              ],
            )
          ],
        ),
        // 分割线
        const Divider(height: 26, thickness: 0.4),
      ],
    );
  }

// 物品状态
  Widget myOperatingState(int? accountId, Wanted item) {
    var _userModel = Provider.of<UserModel>(context).isMe(accountId);
    if (!_userModel) {
      return YellowButtonWidget(
        text: '供应',
        width: 50,
        height: 30,
        onPressed: () {
          ModalBottomSheet(
            heightFactor: 0.8,
            builder: (BuildContext context) => ReadyWantPage(
              item: item,
              marketHashName: widget.marketHashName,
              onFinished: (items) {
                if (items == null) {
                  toastInfo('请选择供应的物品');
                  return;
                }
                Navigator.pop(context);
                Future.delayed(const Duration(milliseconds: 250), () {
                  _presentConformSellDialog(items);
                });
              },
            ),
          ).present(context);
        },
      );
    } else {
      return YellowButtonWidget(
        text: '终止',
        width: 50,
        height: 30,
        backgroundColor: '#F4443E',
        onPressed: () {
          if (item.remainNum! > 0) {
            AppDialog(
              title: '终止求购',
              contentWidgets: [
                Center(
                    child: Column(children: [
                  Text('总求购${item.totalNum}件，已完成${item.finishNum}件，是否终止订单'),
                  RichText(
                      text: TextSpan(
                          text: '预计解冻余额：',
                          style: const TextStyle(color: Color(0xff333333)),
                          children: [
                        TextSpan(
                            text:
                                '¥${(item.unitPrice ?? 0) * (item.remainNum ?? 0)}',
                            style: const TextStyle(
                                color: AppColors.primaryYellow)),
                      ]))
                ]))
              ],
              actions: [
                AppDialogAction.cancel(
                  title: '返回',
                  onTap: () {
                    Navigator.pop(context, false);
                  },
                ),
                AppDialogAction.confirm(
                  title: '确认终止',
                  onTap: () async {
                    // 确认终止
                    final api = getOpenapi().getWantedApi();
                    Response<PackBool> resp = await api.cancelWanted(
                      wantedCancelParams:
                          WantedCancelParams((b) => b..wantedId = item.id),
                    );
                    if (resp.statusCode == 200 && resp.data!.code == 0) {
                      toastInfo('求购已终止，余额已解冻');
                      Navigator.pop(context, false);
                      _model.refresh();
                    }
                  },
                ),
              ],
            ).present(context).then((v) => Flog('你点击了$v'));
          } else {
            AppDialog(
              title: '终止求购',
              contentWidgets: [
                const Center(
                  child: Text(
                    '当前饰品求购有订单在进行中，无法终止。请在订单完成后再终止求购。',
                    textAlign: TextAlign.center,
                  ),
                )
              ],
              actions: [
                AppDialogAction.cancel(
                  title: '确认',
                  onTap: () {
                    Navigator.pop(context, false);
                  },
                ),
                AppDialogAction.confirm(
                  title: '查看求购',
                  onTap: () {
                    Navigator.pop(context, false);
                    final route =
                        WantTabsPageRoute(defaultTab: WantTabsPageTab.launch);
                    NavigatorUtils.push(context, route);
                  },
                ),
              ],
            ).present(context).then((v) => Flog('你点击了$v'));
          }
        },
      );
    }
  }
}
