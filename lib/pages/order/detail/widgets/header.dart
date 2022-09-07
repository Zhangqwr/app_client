import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/packages/counter/src/counter.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_fail_reason.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

typedef OrderTimerExpired = void Function();

/// 头部视图（订单详情）
class Header extends StatelessWidget {
  const Header({
    Key? key,
    required this.order,
    this.onExpired,
  }) : super(key: key);
  final Order order;
  final OrderTimerExpired? onExpired;

  @override
  Widget build(BuildContext context) {
    return _buildMainContent(context);
  }

  Widget _buildMainContent(BuildContext context) {
    return Container(
      color: AppColors.darkBackground,
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.screenPadding,
        vertical: Dimens.gap22,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 需要提示时间的，提示
          if (order.isTimeLimited) _buildCounter(context, order),

          /// 失败了直接提示
          if (order.isFailed) ...[
            _buildFailTitle(context, order.getTips().hintLabel),

            /// 失败原因优先考虑后台返回
            _buildSubTitle(order.failReason ??
                CommonFailCodeStatusExtension.getErrorDescByCode(
                    order.failCode)),
          ]

          /// 成功了直接提示
          else if (order.isSuccess)
            _buildSuccessTitle(context, order.getTips().hintLabel)
          else

            /// 其他状态
            _buildSubTitle(order.getTips().hintLabel),
        ],
      ),
    );
  }

  /// 倒计时
  Widget _buildCounter(BuildContext context, Order order) {
    final builder = (String text) => Text(
          '$text',
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
          ),
        );
    return Counter(
      id: order.orderId,
      seconds: order.expireSeconds.toInt(),
      onExpired: onExpired,
      builder: (context, second) {
        if (second == null) {
          return builder("--:--:--");
        }
        if (second < 0) {
          return builder('已超时');
        }
        return builder(second.counterFormatted);
      },
    );
  }

  Widget _buildFailTitle(BuildContext context, String? title) {
    return Text(
      title ?? S.of(context).unknownError,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildSuccessTitle(BuildContext context, String? title) {
    return Text(
      title ?? S.of(context).success,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildSubTitle(String? reason) {
    return Text(
      reason ?? '',
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
