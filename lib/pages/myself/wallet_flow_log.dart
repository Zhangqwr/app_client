import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class WalletFlowLogModel extends ViewStateRefreshListModel<AccountingFlow> {

  @override
  Future<List<AccountingFlow>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getAccountApi();
    /// TODO: 明细接口缺少分页
    Response<PackListAbcAccountingFlow> resp = await api.accountingFlow();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.data!.asList();
    }
    return [];
  }
}

class WalletFlowLogPage extends StatefulWidget {
  const WalletFlowLogPage({Key? key}) : super(key: key);

  @override
  _WalletFlowPageState createState() => _WalletFlowPageState();
}

class _WalletFlowPageState extends State<WalletFlowLogPage> {
  WalletFlowLogModel model = WalletFlowLogModel();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('流水明细'),
      ),
      body: ProviderWidget<WalletFlowLogModel>(
        builder: buildWalletFlowLog,
        model: model,
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildWalletFlowLog(context, model, null),
      ),
    );
  }

  Widget buildWalletFlowLog(BuildContext context, WalletFlowLogModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          itemCount: model.list.length,
          separatorBuilder: (context, index) => Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            AccountingFlow item = model.list[index];

            return buildNode(context, item);
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
    );
  }
}

Widget buildNode(BuildContext context, AccountingFlow item) {

  List<Widget> itemrightWidgets = [
    Text(
      item.amount.toString(),
      style: TextStyle(
        fontSize: 12,
        color: Colours.ADColor("#666666"),
      ),
    ),
    Text(
      (item.balance!+item.cashBalance!+item.freezeBalance!).toString(),
      style: TextStyle(
        fontSize: 12,
        color: Colours.ADColor("#666666"),
      ),
    ),
  ];

  List<Widget> itemWidgets = [
    Expanded(
      flex: 1,
      child: Container(
        height: 66,
        margin: EdgeInsets.only(left: 7),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.type.toString(),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: TextStyle(
                fontSize: 14,
                color: Colours.ADColor("#14191E"),
              ),
            ),
            Text(
              item.createTime.toString(),
              style: TextStyle(
                fontSize: 13,
                color: Colours.ADColor("#FFBB34"),
              ),
            ),
          ],
        ),
      ),
    ),
    Padding(
      padding: const EdgeInsets.only(left: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: itemrightWidgets,
      ),
    )
  ];

  return Container(
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.createTime.toString().split(".")[0],
                style: TextStyle(
                  fontSize: 13,
                  color: Colours.ADColor("#666666"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Row(
                  children: itemWidgets,
                ),
              ),

            ],
          ),
        ),
      ],
    ),
  );
}