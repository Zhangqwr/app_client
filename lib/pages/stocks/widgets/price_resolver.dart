import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/model/key_value_pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/pages/stocks/widgets/merge_button.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_strategy.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/sell_earning_bar.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

/// 价格收集器
class PriceResolver extends StatefulWidget {
  const PriceResolver({
    Key? key,
    required this.items,
    required this.confirmText,
    required this.onConfirm,
  }) : super(key: key);

  final List<ModifyPriceStockDate> items;

  final String confirmText;

  final VoidCallback onConfirm;

  @override
  State<PriceResolver> createState() => _PriceResolverState();
}

class _PriceResolverState extends State<PriceResolver> {
  /// 盛放所有物品上输入框的TextEditingController
  late final _controllerPocket =
      KeyValuePocket<String, TextEditingController>(builder: (key) {
    final data = widget.items.firstWhere((element) => element.appAsset == key);
    final ret = TextEditingController()
      ..text = (data.offer != null ? data.offer.toString() : '');
    ret.addListener(() {
      _onTextEditingControllerChanged(ret, forItem: data);
    });
    return ret;
  });

  /// 获取一遍，避免没有展示的条目没有创建TextEditingController
  void _initControllerPocket() {
    _controllerPocket.getValues(
      byKeys: widget.items.map((e) => e.appAsset).toList(growable: false),
    );
  }

  /// 盛放所有物品上输入框的FocusNode
  late final _focusNodesPocket = KeyValuePocket<num, FocusNode>(builder: (key) {
    final data = _items[key.toInt()];
    final focusNode = FocusNode();
    focusNode.addListener(() {
      // 打点：定价页点击价格输入框，获取焦点时
      if (focusNode.hasFocus) {
        EventTrackerInventory.clickConfirmPriceItemInput(data.steamPrice);
      }
    });
    return focusNode;
  });

  /// 价值统计
  late final BehaviorSubject<CountValueData> _statistics =
      BehaviorSubject<CountValueData>.seeded(
          CountValueData(count: _items.length, value: 0));

  /// 是否处于合并状态
  var _folded = false;
  final List<ModifyPriceStockDate> _items = [];

  /// 记录定价策略的组件
  GlobalKey _priceStrategyKey = GlobalKey();
  var _priceStrategyShow = false;

  /// 是否为显示失败原因的模式。
  bool get failMode =>
      widget.items.where((element) => element.failReason != null).isNotEmpty;

  _onTextEditingControllerChanged(TextEditingController controller,
      {required ModifyPriceStockDate forItem}) {
    try {
      // Log.d('value changed $value');
      final price = double.parse(controller.text.trimCurrencySymbol());
      forItem.offer = price;
      forItem.children?.forEach((element) {
        element.offer = price;
        _controllerPocket.getValue(byKey: element.appAsset).text =
            controller.text;
      });
    } catch (e) {
      forItem.offer = null;
      forItem.children?.forEach((element) {
        element.offer = null;
        _controllerPocket.getValue(byKey: element.appAsset).text = "";
      });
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
    if (!_folded) {
      final items = _unfold();
      _items.clear();
      _items.addAll(items);
    } else {
      final items = _fold();
      _items.clear();
      _items.addAll(items);
    }
  }

  _initFold() {
    widget.items.forEach((element) {
      element.children = null;
    });
    _items.addAll(widget.items);
  }

  List<ModifyPriceStockDate> _unfold() {
    List<ModifyPriceStockDate> ret = [];
    _items.forEach((parent) {
      ret.add(parent);
      final controller = _controllerPocket.getValue(byKey: parent.appAsset);
      if (parent.children != null) {
        parent.children!.forEach((child) {
          ret.add(child);
          child.offer = parent.offer;
          _controllerPocket.getValue(byKey: child.appAsset).text =
              controller.text;
        });
        parent.children = null;
      }
    });
    return ret;
  }

  List<ModifyPriceStockDate> _fold() {
    final ret = widget.items.fold<List<ModifyPriceStockDate>>(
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
    ).toList(growable: false);

    /// 分组价格调整 有多个价格的情况下清空价格，只有一个价格就复制
    ret.forEach((parent) {
      final items = [parent]..addAll(parent.children ?? []);

      /// 按价格分组
      final groups = items
          .where((element) => element.offer != null)
          .fold<List<List<ModifyPriceStockDate>>>([], (group, item) {
        try {
          group.firstWhere((e) => e.first.offer == item.offer).add(item);
        } catch (_) {
          group.add([item]);
        }
        return group;
      });

      /// 若只分成了一组，就使用改组价格。多组则清空价格
      final price = groups.length == 1 ? groups.first.first.offer : null;
      final text = groups.length == 1
          ? _controllerPocket.getValue(byKey: groups.first.first.appAsset).text
          : "";
      items.forEach((element) {
        element.offer = price;
        _controllerPocket.getValue(byKey: element.appAsset).text = text;
      });
    });
    return ret;
  }

  _reset() {
    widget.items.forEach((element) {
      element.offer = null;
      element.failReason = null;
    });
  }

  @override
  void initState() {
    super.initState();
    // widget.items.forEach((element) {
    //   element.failReason = "定价太高了";
    // });
    _reset();
    _initControllerPocket();
    _initFold();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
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
                        _controllerPocket.getValue(byKey: data.appAsset),
                    priceFocusNode: _focusNodesPocket.getValue(byKey: index),
                    enableTyping: !failMode,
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
            if (!failMode)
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
                            initMerged: _folded,
                            onChange: (merged) {
                              _folded = merged;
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
                        Flexible(
                          child: AppButton.positive(
                            height: 37,
                            padding: AppButton.defaultHorizontal,
                            alignment: Alignment.center,
                            text: widget.confirmText,
                            onPressed: () async {
                              /// 收起键盘，避免Dialog消失时键盘再次弹起
                              await context.hideKeyboard();

                              /// 价格没有填写
                              if (widget.items
                                  .any((element) => element.offer == null)) {
                                toastInfo(S.current.pleaseConfirmAllPrice);
                                return;
                              }
                              widget.onConfirm();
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
          /// TODO: -1000 只是为了让视图隐藏起来，优化为视图高度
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
              _controllerPocket.perform(
                task: (key, value) {
                  final item = widget.items
                      .firstWhere((element) => element.appAsset == key);
                  final price = strategy.resolvePrice(item);
                  value.text = price.toStringAsFixed(2).insertSymbolAtStart();
                  item.offer = price;
                },
              );
            },
          ),
        )
      ],
    );
  }
}
