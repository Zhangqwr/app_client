import 'package:cs2go_app/api/common_fail_code.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/detail/widgets/buyer_join_steam_time.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class Header extends StatelessWidget {
  const Header({Key? key, required this.order}) : super(key: key);
  final Order order;

  @override
  Widget build(BuildContext context) {
    bool needsSteamTime = order.orderStatus == null;
    if (needsSteamTime) {
      return _buildMainContent(context);
    }
    return _buildMainContentWithJoinTime(context);
  }

  Widget _buildMainContent(BuildContext context) {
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
                /// 需要提示时间的，提示
                if (order.isTimeLimited && order.expireTime != null)
                  _buildCounter(context, order.expireTime!),

                /// 失败了直接提示
                if (order.isFailed) ...[
                  _buildFailTitle(context, order.getTips(context).label),

                  /// 失败原因优先考虑后台返回
                  _buildSubTitle(order.failReason ??
                      CommonFailCodeStatusExtension.getErrorDescByCode(
                          order.failCode)),
                ]

                /// 成功了直接提示
                else if (order.isSuccess)
                  _buildSuccessTitle(context, order.getTips(context).label)
                else

                  /// 其他状态
                  _buildSubTitle(order.getTips(context).label),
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
    bool isBuyer = context.read<UserModel>().user!.id == order.buyerId;
    return Stack(
      children: [
        Column(
          children: [
            _buildMainContent(context),
            _buildPlaceholderForJoinTime(),
          ],
        ),
        Positioned(
          left: Dimens.gap15,
          right: Dimens.gap15,
          bottom: Dimens.gap15,
          child: BuyerJoinSteamTime(
              isBuyer: isBuyer,
              time: isBuyer ? order.createTime : order.createTime),
        )
      ],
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
        color: Color(0xFFF4443E),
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
