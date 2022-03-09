import 'package:auto_route/auto_route.dart';
import 'package:built_collection/src/list.dart';
import 'package:common_utils/common_utils.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/key_value_pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ConfirmPricePageSuccessCallback = void Function();

class ConfirmPricePage extends StatelessWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  final ConfirmPricePageSuccessCallback? onSuccess;

  ConfirmPricePage({Key? key, required this.items, this.onSuccess})
      : super(key: key);

  final _confirmActionContent =
      BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget());
  final _dialogActionEnabled = BehaviorSubject<bool>.seeded(true);

  late final _controllerPocket =
      KeyValuePocket<num, TextEditingController>(builder: (key) {
    final data = items[key.toInt()];
    return TextEditingController()
      ..text = (data.offer != null ? data.offer.toString() : '');
  });

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Scaffold(
          backgroundColor: AppColors.appBackground,
          appBar: AppBar(
            title: buildAppbarTitle('饰品上架'),
            actions: [
              buildAppbarTextAction(
                  title: '一键定价',
                  action: () {
                    /// 获取一遍，避免没有展示的条目没有创建TextEditingController
                    _controllerPocket.getValues(
                      byKeys:
                          List<num>.generate(items.length, (index) => index),
                    );
                    _controllerPocket.perform(
                      task: (key, value) {
                        final item = items[key.toInt()];
                        value.text = item.price.toString();
                        item.offer = item.price;
                      },
                    );
                  }),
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
                      priceController: _controllerPocket.getValue(byKey: index),
                    );
                  },
                  itemCount: items.length,
                  separatorBuilder: (BuildContext context, int index) {
                    return const Divider(
                      height: 1,
                    );
                  },
                ),
              ),
              SafeAreaBar(
                color: AppColors.appBackground,
                children: [
                  const Divider(
                    height: 1,
                  ),
                  Container(
                    height: Dimens.toolbarHeight,
                    padding:
                        const EdgeInsets.symmetric(horizontal: Dimens.gap15),
                    child: Row(
                      children: [
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(
                                fontSize: 13, color: Color(0xFF666666)),
                            children: [
                              const TextSpan(text: '共 '),
                              TextSpan(
                                text: items.length.toString(),
                                style: buildHighlightTextStyle(),
                              ),
                              const TextSpan(text: ' 件 '),
                              const TextSpan(text: '总价'),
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
                        const Spacer(),
                        buildConfirmButton(
                          text: '上架',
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
          for (var element in items) {
            element
              ..offer = null
              ..comment = null;
          }
          return true;
        });
  }

  /// 检查上架前的条件是否满足
  bool _checkConfirmCondition() {
    return items.where((element) => element.offer == null).isEmpty;
  }

  /// 计算items的手续费金额
  double calculateFee(List<ModifyPriceStockDate> itemList) {
    double temp =
        items.map((e) => e.price).reduce((value, element) => value + element) *
            0.025;
    return NumUtil.getNumByValueDouble(temp, 2)!.toDouble();
  }

  /// 计算items总金额
  double totalPrice(List<ModifyPriceStockDate> itemList) {
    double temp =
        items.map((e) => e.price).reduce((value, element) => value + element);
    return NumUtil.getNumByValueDouble(temp, 2)!.toDouble();
  }

  _presentConfirmDialog(BuildContext context) {
    /// 收起键盘，避免Dialog消失时键盘再次弹起
    FocusScope.of(context).requestFocus(FocusNode());
    AppDialog(
      barrierDismissible: false,
      title: '上架确认',
      contentWidgets: [
        Row(
          children: [
            _buildConfirmTitle('数量'),
            const Spacer(),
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
            const Spacer(),
            RichText(
              text: TextSpan(
                  children: '{${calculateFee(items).toString()}} 元'
                      .toRichTextChildren()),
            ),
          ],
        ),
        Row(
          children: [
            _buildConfirmTitle('实际收入'),
            const Spacer(),
            RichText(
              text: TextSpan(
                  children:
                      '{${(totalPrice(items) - calculateFee(items)).toString()}} 元'
                          .toRichTextChildren()),
            ),
          ],
        ),
      ],
      actions: [
        AppDialogAction.cancel(
          enabled: _dialogActionEnabled,
          onTap: () {
            Navigator.pop(context);
          },
        ),
        AppDialogAction.confirm(
          dynamicContent: _confirmActionContent,
          onTap: () async {
            try {
              if (_dialogActionEnabled.value == false) {
                return;
              }

              _dialogActionEnabled.add(false);
              _confirmActionContent.add(AppDialogAction.buildLoadingWidget());

              /// 确认上架数据
              final data = items.map(
                (item) => MarketIn((m) {
                  m
                    ..appId = item.appId
                    ..assetId = item.assetId
                    ..price = item.offer.toString();
                }),
              );
              final response = await getOpenapi().getMarketApi().marketOnSells(
                    marketsIn:
                        MarketsIn((b) => b..data = ListBuilder<MarketIn>(data)),
                  );

              _dialogActionEnabled.add(true);
              _confirmActionContent.add(AppDialogAction.buildConfirmWidget());

              /// 请求没有成功
              if (!response.isSuccess) {
                toastInfo(response.statusMessage ?? '未知网络错误');
                return;
              }

              int code = response.data!.code!;
              if (code == ServerErrorCode.invalidSteamTradeLink) {
                /// steam交易链接失效
                Navigator.pop(context);

                /// 等待pop完成后在显示
                Future.delayed(const Duration(milliseconds: 250), () {
                  _presentConfigSteamTradeLinkDialog(context);
                });
                return;
              } else if (code == ServerErrorCode.invalidSteamApiKey) {
                /// steam api key 失效
                Navigator.pop(context);
                Future.delayed(const Duration(milliseconds: 250), () {
                  _presentConfigSteamApiKeyDialog(context);
                });
                return;
              } else if (code != 0) {
                toastInfo(response.data!.msg!);
                return;
              }
              toastInfo('上架成功');
              Navigator.pop(context);
              if (onSuccess != null) {
                onSuccess!();
              }
              context.router.pop();
            } catch (e) {
              toastInfo(e.toString());
              _dialogActionEnabled.add(true);
              _confirmActionContent.add(AppDialogAction.buildConfirmWidget());
            }
          },
        ),
      ],
    ).present(context);
  }

  _presentConfigSteamTradeLinkDialog(BuildContext context) {
    AppDialog(
      title: '上架失败',
      content: '{Steam交易链接}失效，请重新设置。',
      actions: [
        AppDialogAction.cancel(
          onTap: () {
            Navigator.pop(context);
          },
        ),
        AppDialogAction.confirm(
          onTap: () {
            Navigator.pop(context);
            NavigatorUtils.pushNamed(context, RouteName.steamTradeURL);
          },
        ),
      ],
    ).present(context);
  }

  _presentConfigSteamApiKeyDialog(BuildContext context) {
    AppDialog(
      title: '上架失败',
      content: '{Steam Api Key}失效，请重新设置。',
      actions: [
        AppDialogAction.cancel(
          onTap: () {
            Navigator.pop(context);
          },
        ),
        AppDialogAction.confirm(
          onTap: () {
            Navigator.pop(context);
            NavigatorUtils.pushNamed(context, RouteName.steamAPIKey);
          },
        ),
      ],
    ).present(context);
  }

  /// 构建确认条目的标题。如数量、手续费、实际收入
  Widget _buildConfirmTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        color: Color(0xFF333333),
        height: 1.5,
      ),
    );
  }
}
