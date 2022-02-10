import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:cs2go_app/widgets/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

typedef ModifyPricePageSuccessCallback = void Function();

class ModifyPricePage extends StatelessWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  final ModifyPricePageSuccessCallback? onSuccess;
  const ModifyPricePage({Key? key, required this.items, this.onSuccess})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Scaffold(
          backgroundColor: AppColors.appBackground,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            title: buildAppbarTitle('饰品改价'),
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
                    return ModifyPriceStock(
                      data: data,
                      enableComment: false,
                    );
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
                children: [
                  Divider(
                    height: 1,
                  ),
                  Container(
                    height: Dimens.toolbarHeight,
                    padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
                    child: Row(
                      children: [
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                                fontSize: 13, color: Color(0xFF666666)),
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
                                        .reduce(
                                            (value, element) => value + element)
                                        .toString(),
                                style: buildHighlightTextStyle(),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        buildConfirmButton(
                          text: '确认改价',
                          onPressed: () {
                            if (!_checkConfirmCondition()) {
                              toastInfo('请确认全部价格');
                              return;
                            }
                            _presentConfirmDialog(context);
                          },
                        ),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
        onWillPop: () async {
          items.forEach((element) {
            element
              ..offer = null
              ..comment = null;
          });
          return true;
        });
  }

  /// 检查上架前的条件是否满足
  bool _checkConfirmCondition() {
    return items.where((element) => element.offer == null).length <= 0;
  }

  _presentConfirmDialog(BuildContext context) {
    AppDialog(
      title: '上架确认',
      contentWidgets: [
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
        AppDialogAction.confirm(
          onTap: () async {
            bool ret = await _confirmSell();
            if (!ret) {
              toastInfo('出错啦！请重试');
              return;
            }
            toastInfo('上架成功');
            Navigator.pop(context);
            if (onSuccess != null) {
              onSuccess!();
            }
            context.router.pop();
          },
        ),
      ],
    ).present(context).then((value) {});
  }

  /// 构建确认条目的标题。如数量、手续费、实际收入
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

  Future<bool> _confirmSell() async {
    ListBuilder<MarketIn> l = ListBuilder<MarketIn>([]);
    for (int i = 0; i < items.length; i++) {
      var item = items[i];
      var marketIn = new MarketIn(
        (m) {
          m
            ..appId = item.appId
            ..assetId = item.assetId
            ..price = item.offer;
        },
      );
      l.add(marketIn);
    }
    final api = getOpenapi().getMarketApi();
    final response =
        await api.marketOnSells(marketsIn: MarketsIn((b) => b..data = l));
    return response.statusCode == 200 && response.data!.code == 0;
  }
}
