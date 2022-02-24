import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import 'header.dart';

class OrderDetailView extends StatefulWidget {
  const OrderDetailView({Key? key, required this.orderId}) : super(key: key);

  /// 订单id
  final int orderId;

  @override
  _OrderDetailViewState createState() => _OrderDetailViewState();
}

class _OrderDetailViewState extends State<OrderDetailView> {
  Future<OrderSnap>? _future;
  Future<OrderSnap> _reloadOrder() async {
    final response = await getOpenapi()
        .getOrderApi()
        .orderSnap(orderId: widget.orderId.toString());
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
    return FutureBuilder(
      future: _future,
      builder: (BuildContext context, AsyncSnapshot<OrderSnap> snapshot) {
        if (snapshot.hasError) {}
        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Header(),
                ],
              ),
            ),
            _buildOperationBar(context),
          ],
        );
      },
    );
  }

  Widget _buildOperationBar(BuildContext context) {
    return SafeAreaBar(
      children: [
        Divider(
          height: 1,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              YellowButtonWidget(text: '立即发货', onPressed: () {}),
            ],
          ),
        ),
      ],
    );
  }
}
