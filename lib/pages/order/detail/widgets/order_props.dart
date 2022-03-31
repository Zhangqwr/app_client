import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

/// 订单的属性视图
class OrderProps extends StatelessWidget {
  const OrderProps({Key? key, required this.order}) : super(key: key);

  final Order order;

  @override
  Widget build(BuildContext context) {
    bool userIsBuyer = context.read<UserModel>().user!.id == order.buyerId;
    return Column(
      children: [
        const SizedBox(
          height: Dimens.gap8,
        ),
        OrderPropsItem(
          title: S.of(context).orderType,
          builder: (context) {
            return [
              OrderPropsItem.buildValueText(order.getTypeDescription(context))
            ];
          },
        ),
        OrderPropsItem(
          title: S.of(context).orderNumber,
          useSpacer: false,
          builder: (context) {
            return [
              const SizedBox(
                width: 20,
              ),
              Expanded(
                child: Text(
                  order.orderId,
                  style:
                      const TextStyle(fontSize: 15, color: Color(0xff333333)),
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(
                width: Dimens.gap15,
              ),
              TextButton(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: order.orderId));
                  toastInfo(S.of(context).copySuc);
                },
                child: Text(
                  S.of(context).copy,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.primaryYellow,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: TextButton.styleFrom(
                  minimumSize: Size.zero,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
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
        if (userIsBuyer) ...[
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
                    order.amount.toStringAsFixed(2).insertSymbolAtStart(),
                    highlight: true)
              ];
            },
          )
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
                    order.amount.toStringAsFixed(2).insertSymbolAtStart(),
                    highlight: true)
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
                        .insertSymbolAtStart(),
                    highlight: true)
              ];
            },
          ),
        ],

        OrderPropsItem(
          title: S.of(context).payType,
          builder: (context) {
            return [
              OrderPropsItem.buildValueText(order.getPayDescription(context))
            ];
          },
        ),
        const SizedBox(
          height: Dimens.gap8,
        ),
        const Divider(
          height: 1,
        ),
      ],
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

  static Widget buildValueText(String? string,
      {bool bold = true, bool highlight = false}) {
    return Text(
      string ?? '',
      style: TextStyle(
        color: highlight ? AppColors.primaryYellow : const Color(0xFF333333),
        fontSize: 15,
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
      style: const TextStyle(color: Color(0xFF666666), fontSize: 15),
    );
  }
}
