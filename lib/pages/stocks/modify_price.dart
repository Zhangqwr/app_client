import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/dialogs/inventory_change_price_success_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_online_confirm_dialog.dart';
import 'package:cs2go_app/events/modify_price_event.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/price_resolver.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ModifyPricePageSuccessCallback = void Function();

// 饰品改价页面
class ModifyPricePage extends StatelessWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;

  final _confirmActionContent =
      BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget());
  final _dialogActionEnabled = BehaviorSubject<bool>.seeded(true);

  ModifyPricePage({Key? key, required this.items}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: buildAppbarTitle(S.current.goodsChangePrice),
      ),
      body: PriceResolver(
        items: items,
        confirmText: S.current.confirmChangePrice,
        onConfirm: () {
          _presentConfirmDialog(context);
        },
      ),
    );
  }

  _presentConfirmDialog(BuildContext context) async {
    presentInventoryOnlineConfirmDialog(
      context,
      title: S.current.confirmChangePrice,
      items: items,
      cancelEnabled: _dialogActionEnabled,
      confirmContent: _confirmActionContent,
      onConfirm: () async {
        if (_dialogActionEnabled.value == false) {
          return;
        }
        try {
          _dialogActionEnabled.add(false);
          _confirmActionContent.add(AppDialogAction.buildLoadingWidget());

          /// 确认改价数据
          final data = items.map(
            (e) => AppAssetModifyPrice((m) {
              m
                ..appAsset = e.appAsset
                ..price = e.offer.toString();
            }),
          );

          final response = await BaseNetWork.instance.openapi
              .getMarketApi()
              .itemsModifyPrice(
            appAssetsModifyPrice: AppAssetsModifyPrice((m) {
              m.data = ListBuilder<AppAssetModifyPrice>(data);
            }),
          );

          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());

          /// 请求成功，业务失败
          if (response.data!.code != 0) {
            toastInfo(response.data!.msg!);
            return;
          }
          AppDialog.dismiss(context);
          _presentSuccessDialog(context, response.data!.data!);
        } catch (e) {
          toastInfo(e.asErrorString());
          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());
        }
      },
    );
  }

  _presentSuccessDialog(BuildContext context, int successCount) async {
    await presentInventoryChangePriceSuccessDialog(
      context,
      success: successCount,
      expect: items.length,
    );

    List<String> appAssets = [];
    for (var element in items) {
      final id = element.appAsset;
      appAssets.add(id);
    }
    if (appAssets.isNotEmpty) {
      eventBusUtil.emit(ModifyPriceEvent(appAssets));
    }
    context.router.pop();
  }
}
