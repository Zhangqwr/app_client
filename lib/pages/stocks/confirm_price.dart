import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:cs2go_app/widgets/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ConfirmPricePage extends StatelessWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  const ConfirmPricePage({Key? key, required this.items}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: buildAppbarTitle('饰品上架'),
        actions: [
          buildAppbarTextAction(title: '一键定价', action: () {}),
        ],
      ),
      body: Column(
        children: [
          Flexible(
            child: ListView.separated(
              itemBuilder: (BuildContext context, int index) {
                final data = items[index];
                return ModifyPriceStock(data: data);
              },
              itemCount: items.length,
              separatorBuilder: (BuildContext context, int index) {
                return Divider(
                  height: 1,
                );
              },
            ),
          ),
          SafeAreaBar(
            color: AppColors.appBackground,
            child: Container(
              height: 44,
              padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 13, color: Color(0xFF666666)),
                      children: [
                        TextSpan(text: '共 '),
                        TextSpan(
                          text: items.length.toString(),
                          style: buildHighlightTextStyle(),
                        ),
                        TextSpan(text: ' 件 '),
                        TextSpan(text: '总价'),
                        TextSpan(
                          text: ' ￥' +
                              items
                                  .map((e) => e.price)
                                  .reduce((value, element) => value + element)
                                  .toString(),
                          style: buildHighlightTextStyle(),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  buildConfirmButton(
                    text: '上架',
                    onPressed: () {
                      _presentConfirmDialog(context);
                    },
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  _presentConfirmDialog(BuildContext context) {
    AppDialog(
      titleText: '上架确认',
      content: [
        Row(
          children: [
            _buildConfirmTitle('数量'),
            Spacer(),
            RichText(
              text: TextSpan(
                children: '{${items.length.toString()}} 件'.toRichTextChildren(),
              ),
            ),
          ],
        ),
        Row(
          children: [
            _buildConfirmTitle('手续费'),
            Spacer(),
            RichText(
              text: TextSpan(children: '{100} 元'.toRichTextChildren()),
            ),
          ],
        ),
        Row(
          children: [
            _buildConfirmTitle('实际收入'),
            Spacer(),
            RichText(
              text: TextSpan(children: '{100} 元'.toRichTextChildren()),
            ),
          ],
        ),
      ],
      actions: [
        AppDialogAction.cancel(
          onTap: () {
            Navigator.pop(context);
          },
        ),
        AppDialogAction.confirm(),
      ],
    ).present(context).then((value) {});
  }

  Widget _buildConfirmTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 12,
        color: Color(0xFF333333),
        height: 1.5,
      ),
    );
  }
}
