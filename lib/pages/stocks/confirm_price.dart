import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/dialogs/inventory_online_confirm_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_online_fail_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_online_success_dialog.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/key_value_pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/pages/stocks/widgets/merge_button.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_strategy.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/sell_earning_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ConfirmPricePageSuccessCallback = void Function();

// 饰品上架页面
class ConfirmPricePage extends StatefulWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  final ConfirmPricePageSuccessCallback? onSuccess;

  ConfirmPricePage({Key? key, required this.items, this.onSuccess})
      : super(key: key);

  @override
  State<ConfirmPricePage> createState() => _ConfirmPricePageState();
}

class _ConfirmPricePageState extends State<ConfirmPricePage> {
  final _confirmActionContent =
      BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget());

  final _dialogActionEnabled = BehaviorSubject<bool>.seeded(true);

  /// 盛放所有物品上输入框的TextEditingController
  late final _controllerPocket =
      KeyValuePocket<num, TextEditingController>(builder: (key) {
    final data = widget.items[key.toInt()];
    final ret = TextEditingController()
      ..text = (data.offer != null ? data.offer.toString() : '');
    ret.addListener(() {
      _onTextEditingControllerChanged(ret, forItem: data);
    });
    return ret;
  });

  /// 盛放所有物品上输入框的FocusNode
  late final _focusNodesPocket = KeyValuePocket<num, FocusNode>(builder: (key) {
    final data = _items[key.toInt()];
    final focusNode = FocusNode();
    focusNode.addListener(() {
      // 打点：定价页点击价格输入框，获取焦点时
      if (focusNode.hasFocus) {
        EventTrackerInventory.clickConfirmPriceItemInput(data.price);
      }
    });
    return focusNode;
  });

  /// 价值统计
  late final BehaviorSubject<CountValueData> _statistics =
      BehaviorSubject<CountValueData>.seeded(
          CountValueData(count: _items.length, value: 0));

  /// 是否处于合并状态
  var _merged = false;
  final List<ModifyPriceStockDate> _items = [];
  List<ModifyPriceStockDate>? _grouped;

  /// 记录定价策略的组件
  GlobalKey _priceStrategyKey = GlobalKey();
  var _priceStrategyShow = false;

  _onTextEditingControllerChanged(TextEditingController controller,
      {required ModifyPriceStockDate forItem}) {
    try {
      // Log.d('value changed $value');
      forItem.offer = double.parse(controller.text.trimCurrencySymbol());
    } catch (e) {
      forItem.offer = null;
    }
    _updateStatistics();
  }

  _updateStatistics() {
    final values = _controllerPocket
        .getValues()
        .map((e) =>
            e.text.isEmpty ? 0.0 : double.parse(e.text.trimCurrencySymbol()))
        .toList();
    _statistics.value = _statistics.value
        .copyWith(value: Calculator.calcSellEarnings(values).doubleValue);
  }

  _onMergeChanged() {
    _items.clear();
    if (!_merged) {
      widget.items.forEach((element) {
        element.children = null;
      });
      _items.addAll(widget.items);
    } else {
      _group();
      _items.addAll(_grouped ?? []);
    }
  }

  _group() {
    _grouped = widget.items.fold<List<ModifyPriceStockDate>>(
      [],
      (previousValue, element) {
        if (element.phaseName != null && element.phaseName!.isNotEmpty) {
          previousValue.add(element);
        } else {
          try {
            final parent = previousValue
                .firstWhere((e) => e.marketHashName == element.marketHashName);
            if (parent.children == null) {
              parent.children = [];
            }
            parent.children?.add(element);
          } catch (_) {
            previousValue.add(element);
          }
        }
        return previousValue;
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _onMergeChanged();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            leading: const CustomBackButton(),
            title: widget.buildAppbarTitle(S.current.goodsToTheShelves),
            actions: [
              widget.buildAppbarTextAction(
                  title: S.current.oneKeyFixPrice,
                  action: () {
                    // 打点：一键定价
                    EventTrackerInventory.clickArriveOneKeySetPriceBtn(
                        widget.items.length);

                    /// 获取一遍，避免没有展示的条目没有创建TextEditingController
                    _controllerPocket.getValues(
                      byKeys: List<num>.generate(
                          widget.items.length, (index) => index),
                    );
                    _controllerPocket.perform(
                      task: (key, value) {
                        final item = widget.items[key.toInt()];
                        value.text =
                            item.price.toStringAsFixed(2).insertSymbolAtStart();
                        item.offer = item.price;
                      },
                    );
                  }),
            ],
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  StreamBuilder<CountValueData>(
                    stream: _statistics,
                    builder: (BuildContext context,
                        AsyncSnapshot<CountValueData> snapshot) {
                      return SellEarningBar(
                        number: snapshot.data?.count,
                        amount: snapshot.data?.value,
                      );
                    },
                  ),
                  Flexible(
                    child: ListView.separated(
                      itemBuilder: (BuildContext context, int index) {
                        final data = _items[index];
                        return ModifyPriceStock(
                          data: data,
                          priceController:
                              _controllerPocket.getValue(byKey: index),
                          priceFocusNode:
                              _focusNodesPocket.getValue(byKey: index),
                        );
                      },
                      itemCount: _items.length,
                      separatorBuilder: (BuildContext context, int index) {
                        return const Divider(
                          height: 1,
                        );
                      },
                    ),
                  ),
                  // 底部工具栏
                  SafeAreaBar(
                    color: Colors.white,
                    children: [
                      const Divider(
                        height: 1,
                      ),
                      Container(
                        height: Dimens.toolbarHeight,
                        child: Row(
                          children: [
                            SizedBox(
                              height: double.infinity,
                              width: 68,
                              child: MergeButton(
                                initMerged: _merged,
                                onChange: (merged) {
                                  _merged = merged;
                                  setState(() {
                                    _onMergeChanged();
                                  });
                                },
                              ),
                            ),
                            Flexible(
                              child: AppButton.negative(
                                height: 37,
                                padding: AppButton.defaultHorizontal,
                                alignment: Alignment.center,
                                text: S.current.setPrice,
                                onPressed: () {
                                  setState(() {
                                    _priceStrategyShow = !_priceStrategyShow;
                                  });
                                },
                              ),
                            ),
                            Gaps.hGap10,
                            // 上架按钮
                            Flexible(
                              child: AppButton.positive(
                                height: 37,
                                padding: AppButton.defaultHorizontal,
                                alignment: Alignment.center,
                                text: S.current.confirmSell,
                                onPressed: () {
                                  _onInventoryOnlineClick(context);
                                },
                              ),
                            ),
                            Gaps.hGap15,
                          ],
                        ),
                      )
                    ],
                  )
                ],
              ),
              Positioned(
                bottom: _priceStrategyShow ? 0 : -1000,
                left: 0,
                right: 0,
                child: ModifyPriceStrategy(
                  key: _priceStrategyKey,
                  onCancel: () {
                    setState(() {
                      _priceStrategyShow = !_priceStrategyShow;
                    });
                  },
                  onStrategyChange: (strategy) {
                    /// 获取一遍，避免没有展示的条目没有创建TextEditingController
                    _controllerPocket.getValues(
                      byKeys: List<num>.generate(
                          widget.items.length, (index) => index),
                    );
                    _controllerPocket.perform(
                      task: (key, value) {
                        final item = widget.items[key.toInt()];
                        final price = strategy.resolvePrice(item);
                        value.text =
                            price.toStringAsFixed(2).insertSymbolAtStart();
                        item.offer = price;
                      },
                    );
                  },
                ),
              )
            ],
          ),
        ),
        onWillPop: () async {
          for (var element in widget.items) {
            element
              ..offer = null
              ..comment = null;
          }
          return true;
        });
  }

  /// 上架按钮点击动作
  _onInventoryOnlineClick(BuildContext context) async {
    // 打点：点击上架
    EventTrackerInventory.clickConfirmPricePageArriveBtn();

    /// 收起键盘，避免Dialog消失时键盘再次弹起
    await context.hideKeyboard();

    /// 价格没有填写
    if (widget.items.any((element) => element.offer == null)) {
      toastInfo(S.current.pleaseConfirmAllPrice);
      return;
    }
    final checker = RequirementChecker.only(items: [
      RequirementItem.account,
      RequirementItem.shop,
    ]);
    if (checker.isHeavy()) {
      context.showLoading();
    }
    final anyChecker = await checker.check();
    if (checker.isHeavy()) {
      context.hideLoading();
    }
    if (anyChecker != null) {
      anyChecker.process(context, BusinessTypeEnum.sell);
      return;
    }
    _presentConfirmDialog(context);
  }

  _presentConfirmDialog(BuildContext context) async {
    presentInventoryOnlineConfirmDialog(
      context,
      items: widget.items,
      cancelEnabled: _dialogActionEnabled,
      confirmContent: _confirmActionContent,
      onConfirm: () async {
        if (_dialogActionEnabled.value == false) {
          return;
        }
        try {
          _dialogActionEnabled.add(false);
          _confirmActionContent.add(AppDialogAction.buildLoadingWidget());

          /// 确认上架数据
          final data = widget.items.map(
            (item) => AppAssetIn((m) {
              m
                ..appAsset = item.appAsset
                ..price = item.offer.toString();
            }),
          );
          final response = await BaseNetWork.instance.openapi
              .getMarketApi()
              .marketOnSells(
                appAssetsIn:
                    AppAssetsIn((b) => b..data = ListBuilder<AppAssetIn>(data)),
              );

          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());

          int code = response.data!.code!;
          if (code != 0) {
            final checker = RequirementChecker.only(items: [
              RequirementItem.account,
              RequirementItem.shop,
              RequirementItem.steamCookie,
              RequirementItem.steamAllInfo,
              RequirementItem.steamGuard,
            ]);
            final anyChecker = await checker.check(response: response);
            if (anyChecker != null) {
              // 上报上架失败原因
              EventTrackerInventory.confirmPricePageArriveFail(
                  reason: anyChecker.eventTrackerReason);
              final ret =
                  await anyChecker.process(context, BusinessTypeEnum.sell);
              if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
                context.router.pushNamed(RouteName.steamUpdateCookie);
              }
            } else {
              presentInventoryOnlineFailDialog(context);
            }
            return;
          }
          AppDialog.dismiss(context);

          // 展示上架结果
          final successCount = response.data!.data!;
          // 打点：上报上架结果
          EventTrackerInventory.confirmPricePageArriveResult(successCount == 0
              ? '失败'
              : (successCount == widget.items.length ? '成功' : '部分成功'));
          await presentInventoryOnlineSuccessDialog(
            context,
            successCount: successCount,
            items: widget.items,
          );
          widget.onSuccess?.call();
          context.router.pop();
        } catch (e) {
          toastInfo(e.asErrorString());
          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());
        }
      },
    );
  }
}
