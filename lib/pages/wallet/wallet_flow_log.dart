import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/financial_flow_type.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../models/view_model/user_model.dart';

class WalletFlowLogModel extends ViewStateRefreshListModel<AccountingFlow> {
  @override
  Future<List<AccountingFlow>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();

    Response<PageAccountingFlow> resp =
        await api.accountingFlow(page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

/// 流水明细页面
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
        leading: const CustomBackButton(),
        centerTitle: true,
        title: Text(S.current.flowDetails),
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

  Widget buildWalletFlowLog(
      BuildContext context, WalletFlowLogModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding: EdgeInsets.only(
              top: 6, bottom: MediaQuery.of(context).padding.bottom),
          itemCount: model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 6,
            thickness: 6,
            color: Colors.transparent,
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
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: S.current.placeholderNoDataMsg,
    );
  }
}

Widget buildNode(BuildContext context, AccountingFlow item) {
  final user = context.read<UserModel>();
  List<Widget> itemRightWidgets = [
    Text(
      item.amount < 0
          ? "- " +
              (0 - item.amount)
                  .toStringAsFixed(2)
                  .insertSymbolAtStart('', user.currency())
          : "+ " +
              (item.amount)
                  .toStringAsFixed(2)
                  .insertSymbolAtStart('', user.currency()),
      style: TextStyle(
        fontSize: 13,
        color: AppColors.fromHex("#14151A"),
      ),
    ),
    Gaps.vGap10,
    Text(
      ((item.balance ?? 0) + (item.cashBalance ?? 0))
          .toStringAsFixed(2)
          .insertSymbolAtStart('', user.currency()),
      style: TextStyle(
        fontSize: 11,
        color: AppColors.fromHex("#7F7F8E"),
      ),
    ),
  ];

  List<Widget> itemWidgets = [
    Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            getFinancialFlowType(item.type),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.fromHex("#14151A"),
            ),
          ),
          Gaps.vGap10,
          Text(
            item.createTime.formattedDotByYYYYMDDHHMMSS,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.fromHex("#7F7F8E"),
            ),
          ),
        ],
      ),
    ),
    Padding(
      padding: const EdgeInsets.only(left: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: itemRightWidgets,
      ),
    )
  ];

  return Container(
    color: AppColors.colorFFF,
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: itemWidgets,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
