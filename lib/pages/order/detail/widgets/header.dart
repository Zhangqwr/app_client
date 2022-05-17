import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_fail_reason.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class Header extends StatelessWidget {
  const Header({Key? key, required this.order}) : super(key: key);
  final Order order;

  @override
  Widget build(BuildContext context) {
    return _buildMainContent(context);
  }

  Widget _buildMainContent(BuildContext context) {
    return Container(
      color: AppColors.darkBackground,
      height: 83,
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.gap15,
        vertical: Dimens.gap22,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 需要提示时间的，提示
          if (order.isTimeLimited && order.expireTime != null)
            _buildCounter(context, order.expireTime!),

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
          else if (order.isWaitingCheck)

            /// 特殊情况，前端报价失败，等待后台确认
            _buildSubTitle(
              S.current.pleaseWaitOfferCheck,
            )
          else

            /// 其他状态
            _buildSubTitle(order.getTips().hintLabel),
        ],
      ),
    );
  }

  /// 倒计时
  Widget _buildCounter(BuildContext context, DateTime deadline) {
    return Text(
      '${S.of(context).expiresTime}${deadline.toLocal().formattedByYYYYMMDDHHMMSS}',
      style: const TextStyle(
        fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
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
        fontSize: 11,
      ),
    );
  }
}
