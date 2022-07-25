import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:flutter/material.dart';

class GetPriceShowWidget extends StatefulWidget {
  // 价格文字
  final num? price;

  // 钱币符号
  final String? currency;

  // 字体
  final String? fontFamily;

  // 钱币符号字体大小
  final double currencySize;

  // 价格字体大小
  final double priceSize;

  // 钱币符号之间的距离
  final double currencyLetterSpacing;

  // 价格数字与数字之间的距离
  final double priceLetterSpacing;

  // 此处适配详情磨损切换列表的价格
  final String? lowPrice;

  // 价格和钱币符号的字体颜色
  final Color? color;

  final FontWeight? fontWeight;

  const GetPriceShowWidget(
      {Key? key,
      this.price,
      required this.currency,
      this.fontFamily = 'DINCPrice',
      this.currencySize = 24,
      this.priceSize = 32,
      this.currencyLetterSpacing = 4.0,
      this.priceLetterSpacing = 0.3,
      this.lowPrice = '',
      this.color = AppColors.primaryYellow,
      this.fontWeight = fontWeightBold})
      : super(key: key);

  @override
  _GetPriceShowWidgetState createState() => _GetPriceShowWidgetState();
}

class _GetPriceShowWidgetState extends State<GetPriceShowWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: TextStyle(
          // fontSize: 22.customFit,
          fontWeight: widget.fontWeight,
          // letterSpacing: -0.5,
          color: widget.color,
          // decoration: TextDecoration.underline,
        ),
        children: [
          TextSpan(
              text: widget.currency?.toCurrencySymbol(),
              style: TextStyle(
                fontSize: widget.currencySize.customFit,
                letterSpacing: widget.currencyLetterSpacing.customFit,
                fontFamily: widget.fontFamily,
              )),
          TextSpan(
            text:
                '${widget.lowPrice != '' ? widget.lowPrice ?? 0.00 : widget.price ?? 0.00}',
            style: TextStyle(
              fontSize: widget.priceSize.customFit,
              fontFamily: widget.fontFamily,
              letterSpacing: widget.priceLetterSpacing.customFit,
            ),
          ),
        ],
      ),
    );
  }
}
