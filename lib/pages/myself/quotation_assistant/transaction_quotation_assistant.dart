import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/myself/quotation_assistant/quotation_assistant_item.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_marquee.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import '../../../generated/l10n.dart';

class BuyOfferModel extends ViewStateRefreshListModel<Order> {
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getOrderApi();

    /// int | null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
    // const int status = 2;
    Response<PageOrder> resp =
        await api.buyOrderLog(page: pageNum, size: pageSize, status: null);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

// 报价助手页面（通过机器人头像跳转进入；购买流程，出售方确认报价；求购流程，买家收货确认报价）
class TransactionQuotationAssistantPage extends StatefulWidget {
  const TransactionQuotationAssistantPage({Key? key}) : super(key: key);

  @override
  _TransactionQuotationAssistantPageState createState() =>
      _TransactionQuotationAssistantPageState();
}

class _TransactionQuotationAssistantPageState
    extends State<TransactionQuotationAssistantPage> {
  BuyOfferModel model = BuyOfferModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Text(S.current.quotationAssistant),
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
    return Column(
      children: [
        CustomMarqueeWidget(
          showText: S.current.quotationAssistantRemindMsg,
        ),
        Expanded(
            child: CustomRefreshListWidget(
          productRealWidget: () {
            return ListView.separated(
                itemCount: model.list.length,
                separatorBuilder: (context, index) => const Divider(
                      height: 6,
                      thickness: 6,
                      color: Colors.transparent,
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
        ))
      ],
    );
  }
}

Widget buildNode(BuildContext context, Order item) {
  return QuotationAssistantItem(item: item);
}
