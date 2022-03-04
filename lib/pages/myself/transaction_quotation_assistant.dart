import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/skeleton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class BuyOfferModel extends ViewStateRefreshListModel<Order> {
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    const int status =
        2; // int | null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
    Response<PageOrder> resp =
        await api.buyOrderLog(page: pageNum, size: pageSize, status: status);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

// 报价助手页面（通过机器人头像跳转进入）
class TransactionQuotationAssistantPage extends StatefulWidget {
  const TransactionQuotationAssistantPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _TransactionQuotationAssistantPageState createState() => _TransactionQuotationAssistantPageState();
}

class _TransactionQuotationAssistantPageState extends State<TransactionQuotationAssistantPage> {
  BuyOfferModel model = BuyOfferModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("等待报价"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: ProviderWidget<BuyOfferModel>(
        builder: buildBuyLog,
        model: model,
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildBuyLog(context, model, null),
      ),
    );
  }

  Widget buildBuyLog(BuildContext context, BuyOfferModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
            itemCount: model.list.length,
            separatorBuilder: (context, index) => const Divider(
                  indent: 10,
                  endIndent: 10,
                  height: 1,
                ),
            itemBuilder: (context, index) {
              Order item = model.list[index];
              return buildNode(context, item);
            });
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
    );
  }
}

Widget buildNode(BuildContext context, Order item) {
  return Container(
    child: Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '出售报价(数据写死)',
                    style: TextStyle(
                        color: Colours.ADColor('#14151A'),
                        fontSize: 12.5,
                        fontWeight: fontWeightMedium),
                  ),
                  Text(
                    '对方加入Steam时间：8888-88-88',
                    style: TextStyle(
                        color: Colours.ADColor('#7F7F8E'), fontSize: 11),
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                  ),
                  RichText(
                      text: TextSpan(
                          style: TextStyle(
                              color: Colours.ADColor('#7F7F8E'), fontSize: 11),
                          children: const [
                        TextSpan(text: '发货'),
                        TextSpan(
                            text: ' 1 ',
                            style: TextStyle(
                                color: AppColors.primaryYellow, fontSize: 11)),
                        TextSpan(text: '件'),
                        TextSpan(text: ' 卖家已发送报价')
                      ]))
                ],
              )),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    child: Text(
                      item.createTime.toString(),
                      style: TextStyle(
                          color: Colours.ADColor('#C7C7D7'), fontSize: 10),
                    ),
                    height: 30,
                  ),
                  GestureDetector(
                      onTap: () {
                        print(999);
                      },
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          // border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(2),
                          color: AppColors.primaryYellow,
                          // color: Colors.red
                        ),
                        child: Text(
                          "点击处理",
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colours.ADColor("#181723")),
                        ),
                      ))
                ],
              )
            ],
          ),
        ),
        const Divider(
          color: AppColors.settingArrow,
          height: 1,
        ),
      ],
    ),
  );
  return Container(
    margin: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
    padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
    decoration: BoxDecoration(
      color: Colours.transaction_bg,
      //设置四周圆角 角度
      borderRadius: const BorderRadius.all(Radius.circular(6.0)),
      //设置四周边框
      border: Border.all(width: 1, color: AppColors.appBackground),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Text(item.createTime.toString()),
              Text(item.orderId),
            ],
          ),
        ),
        const Divider(
          color: AppColors.settingArrow,
          height: 1,
        ),
      ],
    ),
  );
}
