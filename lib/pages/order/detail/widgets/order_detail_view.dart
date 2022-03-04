import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/detail/widgets/order_props.dart';
import 'package:cs2go_app/pages/order/order_utils.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/src/provider.dart';

import 'header.dart';
import 'order_accessory.dart';

class OrderDetailView extends StatefulWidget {
  const OrderDetailView({Key? key, required this.orderId}) : super(key: key);

  /// 订单id
  final String orderId;

  @override
  _OrderDetailViewState createState() => _OrderDetailViewState();
}

class _OrderDetailViewState extends State<OrderDetailView> {
  Future<Order>? _future;
  Future<Order> _reloadOrder() async {
    final response =
        await getOpenapi().getOrderApi().orderInfo(orderId: widget.orderId);
    if (!response.isSuccess) {
      throw response.statusMessage ?? '未知网络错误';
    }
    if (response.data!.code != 0) {
      throw response.data!.msg ?? '未知服务器错误';
    }
    return response.data!.data!;
  }

  @override
  void initState() {
    super.initState();
    _future = _reloadOrder();
  }

  @override
  Widget build(BuildContext context) {
    return StateFutureBuilder<Order>(
      future: _future,
      builder: (BuildContext context, Order data) {
        bool isBuyer = context.read<UserModel>().user!.id == data.buyerId;
        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Header(data: data),
                  OrderAccessory(data: data),
                  OrderProps(data: data),
                ],
              ),
            ),
            if (OrderUtils.checkIfNeedsOperate(data.orderStatus,
                isBuyer: isBuyer))
              _buildOperationBar(context, data),
          ],
        );
      },
      errorWidgetBuilder: (BuildContext context, Object error) {
        return showPlaceholderError(
          showText: error.toString().substring(0, 200),
          onTap: () {
            _reloadOrder();
          },
        );
      },
    );
  }

  /// 底部的操作按钮
  Widget _buildOperationBar(BuildContext context, Order data) {
    return SafeAreaBar(
      children: [
        const Divider(
          height: 1,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              YellowButtonWidget(
                text: OrderUtils.getSuggestOperation(data.orderStatus),
                onPressed: () {
                  if (OrderUtils.checkIfNeedsPay(data.orderStatus)) {
                    _payOrder(data);
                  } else if (OrderUtils.checkIfNeedsDeliver(data.orderStatus)) {
                    _deliverOrder(data);
                  } else if (OrderUtils.checkIfNeedsReceive(data.orderStatus)) {
                    _receiveOrder(data);
                  } else {
                    toastInfo('该订单无需操作');
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 未支付的需要支付
  _payOrder(Order data) {
    toastInfo('立即支付');
  }

  /// 代发货的需要发货
  _deliverOrder(Order data) {
    toastInfo('立即发货');
  }

  /// 待收货的需要收货
  _receiveOrder(Order data) {
    toastInfo('立即收货');
  }
}
