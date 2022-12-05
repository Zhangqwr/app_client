import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/utils/debounce_throttle.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:decimal/decimal.dart';

class PayArgs {
  final int type;
  final String function;
  final int channelId;

  PayArgs({
    required this.type,
    required this.function,
    required this.channelId,
  });
}

// 默认的付款弹出框高度
const double defaultPaySelectionHeight = 450;

// 点击支付回调
typedef PaySelectionOnPay = void Function(
    int payType, String payFunction, int paymentChannelId,
    Decimal money,
    Decimal fee,
    String currency);

/// 支付弹出框组件
class PaySelection extends StatefulWidget {
  const PaySelection(
      {Key? key,
      required this.onPay,
      required this.businessType,
      required this.amount,
      required this.channels})
      : super(key: key);

  final PaySelectionOnPay onPay;

  // 默认金额
  final String amount;

  // 业务场景 1-充值 2-提现 3-购买 4-售卖 5-求购 6-dqf订单
  final BusinessTypeEnum businessType;

  // 支付渠道
  final List<PaymentChannelInfo> channels;

  @override
  _PaySelection createState() => _PaySelection();
}

class _PaySelection extends State<PaySelection> {
  // 选中的对象
  String? _groupValue;

  // 待支付金额
  String? amountToPay = "99999";

  // String _currency = "";

  bool get isSelected => _groupValue != null && _groupValue!.isNotEmpty;

  @override
  void initState() {
    super.initState();

    // 默认选中第一个
    amountToPay = widget.amount;
    if (widget.channels.isNotEmpty) {
      final item = widget.channels.first;
      _groupValue = item.channelId.toString();
      amountToPay = item.businessInfo?.money.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> channelWidgets = <Widget>[];
    final noticeMsg = payNotice(widget.businessType);
    if (widget.channels.isEmpty) {
      /// 没有合适的渠道时，提示当前无法购买
      toastInfo(S.current.buyError);
      Navigator.pop(context, null);
    } else {
      for (PaymentChannelInfo channel in widget.channels) {
        String title = channel.displayInfo!.title!.text;
        if (channel.businessInfo!.fee > 0) {
          title = title +
              "(" +
              S.current.serviceFee +
              ": " +
              channel.businessInfo!.fee.toString().insertSymbolAtStart() +
              ")";
        }
        channelWidgets.add(
          RadioListTile(
            value: channel.channelId.toString(),
            title: Text(title,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.fromHex(channel.displayInfo!.title!.color),
                )),
            activeColor: AppColors.primaryYellow,
            secondary: SizedBox(
                height: 30,
                width: 30,
                child: NetImage(url: channel.displayInfo!.icon)),
            controlAffinity: ListTileControlAffinity.trailing,
            groupValue: _groupValue,
            onChanged: (String? value) {
              setState(() {
                _groupValue = value;
                amountToPay = channel.businessInfo?.money.toString();
              });
            },
          ),
        );
        // AppColors.listingSplit
        channelWidgets.add(const Divider(
            height: 1, color: AppColors.listingSplit, indent: 72));
      }
    }
    channelWidgets.add(Container(
      height: 20,
      color: Colors.transparent,
    ));

    return Container(
      padding: EdgeInsets.only(bottom: duPaddingBottom(context)),
      child: Column(
        children: [
          // 弹框title
          _titleWidget(),
          // 分割线
          Divider(height: 1, color: AppColors.listingSplit),

          /// 黑条文字介绍
          noticeMsg.isNotEmpty
              ? Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  margin: const EdgeInsets.only(bottom: 12),
                  width: double.infinity,
                  color: AppColors.fromHex('#14191E'),
                  child: Center(
                    child: Text(
                      noticeMsg,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.colorFFF,
                      ),
                    ),
                  ),
                )
              : Container(),
          // 待支付金额
          Container(
            margin: const EdgeInsets.only(bottom: 20, top: 13),
            child: Center(
              child: Text(
                amountToPay!.insertSymbolAtStart(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 30,
                  color: AppColors.primaryYellow,
                ),
              ),
            ),
          ),
          // 支付方式列表
          Expanded(
              child: ListView(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: channelWidgets,
          )),
          // 支付按钮
          Container(
            height: 110.customFit,
            padding: const EdgeInsets.all(10),
            child: YellowButtonWidget(
              height: 110.customFit,
              text: S.current.pay,
              width: double.infinity,
              onPressed: isSelected
                  ? debounce(() async {
                      PaymentChannelInfo? selectedItem;
                      for (PaymentChannelInfo element in widget.channels) {
                        if (element.channelId.toString() == _groupValue) {
                          selectedItem = element;
                          break;
                        }
                      }
                      if (selectedItem != null) {
                        final payType = selectedItem.payType;
                        final payFunction =
                            selectedItem.businessInfo?.operation?.goto ?? '';
                        final paymentChannelId = selectedItem.channelId;
                        final Decimal amount = Decimal.parse(selectedItem.businessInfo!.money.toString());
                        final Decimal fee = Decimal.parse(selectedItem.businessInfo!.fee.toString());
                        final currency =
                            selectedItem.businessInfo?.currency ?? '';
                        widget.onPay(
                            payType, payFunction, paymentChannelId,
                            amount, fee,
                            currency);
                      }
                    })
                  : null,
            ),
          )
        ],
      ),
    );
  }

  String payNotice(BusinessTypeEnum businessType) {
    String rs = "";
    switch (businessType) {
      case BusinessTypeEnum.buy:
        rs = S.current.buyPaymentNotice(
          "${ConfigStore.instance.sendDeadlineByHour}",
        );
        break;
      default:
        break;
    }
    return rs;
  }

  Widget _titleWidget() {
    return Container(
      height: 44,
      width: double.infinity,
      margin: const EdgeInsets.only(
        left: 10,
        right: 5,
      ),
      child: Stack(
        children: [
          widget.businessType == BusinessTypeEnum.recharge ||
                  widget.businessType == BusinessTypeEnum.buy ||
                  widget.businessType == BusinessTypeEnum.buyDqf
              ? Center(
                  child: Text(
                    S.current.payment,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF36393D),
                      fontSize: 14,
                    ),
                  ),
                )
              : Container(),
          // 关闭按钮
          Positioned(
              top: 0,
              right: 0,
              bottom: 0,
              child: IconButton(
                alignment: Alignment.centerRight,
                icon: IconFont(
                  IconNames.icon_close,
                  size: 12,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ))
        ],
      ),
    );
  }
}
