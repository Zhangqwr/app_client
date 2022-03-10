import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/detail/widgets/buyer_join_steam_time.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/src/provider.dart';

import '../../order_utils.dart';

class Header extends StatelessWidget {
  const Header({Key? key, required this.data}) : super(key: key);
  final Order data;

  @override
  Widget build(BuildContext context) {
    bool needsSteamTime = data.orderStatus == null;
    if (needsSteamTime) {
      return _buildMainContent();
    }
    return _buildMainContentWithJoinTime(context);
  }

  Widget _buildMainContent() {
    OrderStatusEnum status =
        OrderStatusExtension.getEnumByCode(data.orderStatus);
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF28D2FC),
            Color(0xFF3F7FF5),
          ],
        ),
      ),
      height: 100,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (data.expireTime != null) _buildCounter(data.expireTime!),
                if (OrderUtils.checkIfFailed(data.orderStatus))
                  _buildFailTitle('交易失败'),
                if (OrderUtils.checkIfFailed(data.orderStatus))
                  _buildSubTitle(data.failReason ?? '未知错误')
                else
                  _buildSubTitle(
                      OrderUtils.getStatusDescription(data.orderStatus)),
              ],
            ),
            const Spacer(),
            Image(
              width: 64,
              height: 62,
              image: AssetImage(Assets.images.order.orderDetailHeader.path),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMainContentWithJoinTime(BuildContext context) {
    bool isBuyer = context.read<UserModel>().user!.id == data.buyerId;
    return Stack(
      children: [
        Column(
          children: [
            _buildMainContent(),
            _buildPlaceholderForJoinTime(),
          ],
        ),
        Positioned(
          left: Dimens.gap15,
          right: Dimens.gap15,
          bottom: Dimens.gap15,
          child: BuyerJoinSteamTime(
              isBuyer: isBuyer,
              time: isBuyer ? data.createTime : data.createTime),
        )
      ],
    );
  }

  /// 倒计时
  Widget _buildCounter(DateTime deadline) {
    int times = deadline.second - DateTime.now().second;
    return Counter(
      times: times,
      builder: (BuildContext context, int count) {
        return Text(
          count.counterFormatted,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        );
      },
    );
  }

  Widget _buildFailTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(0xFFF4443E),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildSubTitle(String reason) {
    return Text(
      reason,
      style: const TextStyle(
        color: Color(0x99142A44),
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildPlaceholderForJoinTime() {
    return Container(
      color: Colors.white,
      height: BuyerJoinSteamTime.height + Dimens.gap15 - 6, // padding
    );
  }
}
