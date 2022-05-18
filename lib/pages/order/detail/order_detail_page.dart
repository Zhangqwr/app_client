import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/detail/widgets/order_detail_view.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:flutter/material.dart';

/// 订单详情页面
class OrderDetailPage extends StatelessWidget with AppbarBuilder {
  static const String routeName = "orders/:id";

  const OrderDetailPage(
      {Key? key,
      @PathParam('id') required this.orderId,
      required this.pageFrom})
      : super(key: key);

  /// 订单id
  final String orderId;

  /// 来源页面
  final PageNameEnum? pageFrom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context, S.of(context).orderDetail),
      body: OrderDetailView(
        orderId: orderId,
        pageFrom: pageFrom,
      ),
    );
  }
}
