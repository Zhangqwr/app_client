import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/order_utils.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

/// 订单的属性视图
class OrderProps extends StatelessWidget {
  const OrderProps({Key? key, required this.data}) : super(key: key);

  final Order data;
  @override
  Widget build(BuildContext context) {
    bool userIsBuyer = context.read<UserModel>().user!.id == data.buyerId;
    return Column(
      children: [
        const SizedBox(
          height: Dimens.gap8,
        ),
        OrderPropsItem(
          title: '订单类型',
          builder: (context) {
            return [
              OrderPropsItem.buildValueText(
                  OrderUtils.getTypeDescription(data.type))
            ];
          },
        ),
        OrderPropsItem(
          title: '订单编号',
          useSpacer: false,
          builder: (context) {
            return [
              const SizedBox(
                width: 20,
              ),
              Expanded(
                child: Text(
                  data.orderId,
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
                  Clipboard.setData(ClipboardData(text: data.orderId));
                  toastInfo('复制成功');
                },
                child: const Text(
                  '复制',
                  style: TextStyle(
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
          title: '订单时间',
          builder: (context) {
            return [
              OrderPropsItem.buildValueText(
                data.createTime.toLocal().formattedByYYYYMMDDHHMMSS,
                bold: false,
              )
            ];
          },
        ),

        /// 付钱的作为买家，希望看到卖家信息
        if (userIsBuyer) ...[
          OrderPropsItem(
            title: '卖家',
            builder: (context) {
              return [OrderPropsItem.buildValueText(data.sellerName)];
            },
          ),
          OrderPropsItem(
            title: '购买价格',
            builder: (context) {
              return [
                OrderPropsItem.buildValueText('￥ ${data.amount}',
                    highlight: true)
              ];
            },
          )
        ] else ...[
          OrderPropsItem(
            title: '买家',
            builder: (context) {
              return [OrderPropsItem.buildValueText(data.buyerName)];
            },
          ),
          OrderPropsItem(
            title: '购买价格',
            builder: (context) {
              return [
                OrderPropsItem.buildValueText('￥ ${data.amount}',
                    highlight: true)
              ];
            },
          ),
          OrderPropsItem(
            title: '实际收入',
            builder: (context) {
              return [
                OrderPropsItem.buildValueText('￥ ${data.amount - data.fee}',
                    highlight: true)
              ];
            },
          ),
        ],

        OrderPropsItem(
          title: '支付方式',
          builder: (context) {
            return [
              OrderPropsItem.buildValueText(
                  OrderUtils.getPayDescription(data.payType))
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
