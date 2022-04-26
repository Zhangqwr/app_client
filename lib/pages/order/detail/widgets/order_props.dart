import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../../../models/view_model/user_model.dart';

/// 订单的属性视图
class OrderProps extends StatelessWidget {
  static const double fontSize = 13;
  const OrderProps({Key? key, required this.order}) : super(key: key);

  final Order order;

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserModel>();
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(
            height: Dimens.gap8,
          ),
          OrderPropsItem(
            title: S.of(context).orderType,
            builder: (context) {
              return [
                OrderPropsItem.buildValueText(order.getTypeDescription())
              ];
            },
          ),
          OrderPropsItem(
            title: S.of(context).orderNumber,
            useSpacer: false,
            builder: (context) {
              return [
                Gaps.hGap15,
                Expanded(
                  child: Text(
                    order.orderId,
                    style: const TextStyle(
                      fontSize: OrderProps.fontSize,
                      color: AppColors.color333,
                    ),
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                  ),
                ),
                Gaps.hGap15,
                const SizedBox(
                  width: 1,
                  height: 12,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: AppColors.color333),
                  ),
                ),
                ConvenientButton(
                  direction: Axis.horizontal,
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: order.orderId));
                    toastInfo(S.of(context).copySuc);
                  },
                  children: [
                    Gaps.hGap15,
                    Text(
                      S.of(context).copy,
                      style: const TextStyle(
                        fontSize: OrderProps.fontSize,
                        color: AppColors.primaryYellow,
                      ),
                    ),
                  ],
                ),
              ];
            },
          ),
          OrderPropsItem(
            title: S.of(context).orderTime,
            builder: (context) {
              return [
                OrderPropsItem.buildValueText(
                  order.createTime.toLocal().formattedByYYYYMMDDHHMMSS,
                  bold: false,
                )
              ];
            },
          ),

          /// 付钱的作为买家，希望看到卖家信息
          if (order.isBuyer) ...[
            OrderPropsItem(
              title: S.of(context).seller,
              builder: (context) {
                return [OrderPropsItem.buildValueText(order.sellerName)];
              },
            ),
            OrderPropsItem(
              title: S.of(context).buyPrice,
              builder: (context) {
                return [
                  OrderPropsItem.buildValueText(
                      order.amount
                          .toStringAsFixed(2)
                          .insertSymbolAtStart('', user.currency()),
                      highlight: true)
                ];
              },
            ),
            OrderPropsItem(
              title: S.of(context).payType,
              builder: (context) {
                return [
                  OrderPropsItem.buildValueText(order.getPayDescription())
                ];
              },
            ),
          ] else ...[
            OrderPropsItem(
              title: S.of(context).buyer,
              builder: (context) {
                return [OrderPropsItem.buildValueText(order.buyerName)];
              },
            ),
            OrderPropsItem(
              title: S.of(context).buyPrice,
              builder: (context) {
                return [
                  OrderPropsItem.buildValueText(
                    order.amount
                        .toStringAsFixed(2)
                        .insertSymbolAtStart('', user.currency()),
                    fontSize: 14,
                    highlight: true,
                  )
                ];
              },
            ),
            OrderPropsItem(
              title: S.of(context).payType,
              builder: (context) {
                return [
                  OrderPropsItem.buildValueText(order.getPayDescription())
                ];
              },
            ),
            OrderPropsItem(
              title: S.of(context).realIncome,
              builder: (context) {
                return [
                  OrderPropsItem.buildValueText(
                    (order.amount - order.fee)
                        .toStringAsFixed(2)
                        .insertSymbolAtStart('', user.currency()),
                    highlight: true,
                    fontSize: 14,
                  )
                ];
              },
            ),
          ],

          const SizedBox(
            height: Dimens.gap8,
          ),
          const Divider(
            height: 1,
          ),
        ],
      ),
    );
  }
}

typedef OrderPropsItemBuilder = List<Widget> Function(BuildContext context);

class OrderPropsItem extends StatelessWidget {
  const OrderPropsItem(
      {Key? key,
      required this.title,
      required this.builder,
      this.useSpacer = true})
      : super(key: key);

  final String title;

  /// builder返回的widgets会包含在Row([title, spacer, ...])
  final OrderPropsItemBuilder builder;

  final bool useSpacer;

  static Widget buildValueText(
    String? string, {
    bool bold = false,
    bool highlight = false,
    double fontSize = OrderProps.fontSize,
  }) {
    return Text(
      string ?? '',
      style: TextStyle(
        color: highlight ? AppColors.primaryYellow : AppColors.color333,
        fontSize: fontSize,
        fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.gap15,
        vertical: Dimens.gap8,
      ),
      child: Row(
        children: [
          _buildPropsTitle(title),
          if (useSpacer) const Spacer(),
          ...builder(context),
        ],
      ),
    );
  }

  Widget _buildPropsTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.color333,
        fontSize: OrderProps.fontSize,
      ),
    );
  }
}
