import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/failed_require_try_dialog.dart';
import 'package:cs2go_app/dialogs/want_offer_confirm_dialog.dart';
import 'package:cs2go_app/dialogs/want_offer_confirm_token_dialog.dart';
import 'package:cs2go_app/dialogs/want_offer_fail_dialog.dart';
import 'package:cs2go_app/events/want_not_exist_event.dart';
import 'package:cs2go_app/events/want_offer_success_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/pages/level_details/widgets/ready_want_page.dart';
import 'package:cs2go_app/pages/order/order_service.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/modal_bottom_sheet.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

/// 供应 = 出售
mixin SellMixin<T extends StatefulWidget> on State<T> {
  /// 求购供应
  /// item 求购对象
  sellForWant(Wanted wantItem) async {
    // 上报点击供应
    EventTrackerSelling.clickMallSellingSupplyBtn();

    /// 检查供应权限
    final checker = RequirementChecker.only(items: [
      RequirementItem.login,
      RequirementItem.account,
      RequirementItem.offer,
    ]);
    final anyChecker = await checker.check();
    if (anyChecker != null) {
      anyChecker.process(context);
      // 上报点击供应失败
      EventTrackerSelling.clickMallSellingSupplyFail(
          reason: anyChecker.eventTrackerReason);
      return;
    }

    /// 打开供应库存页选择
    final selectedInventoryList = await _choseInventoryToWant(wantItem);

    /// 取消选择，直接返回
    if (selectedInventoryList == null) {
      return;
    }
    if (selectedInventoryList.isEmpty) {
      toastInfo(S.current.selectSupplyGoods);
      return;
    }

    /// 向用户确认
    EventTrackerSelling.supplyPanelConfirm(
        hashName: wantItem.marketHashName,
        price: wantItem.localUnitPrice.toDouble(),
        pieces: wantItem.remainNum ?? 0);
    final confirmed = await _confirmInventory(selectedInventoryList);
    if (!confirmed) {
      return;
    }

    /// 服务器确认
    final orderIds =
        await _confirmSellToServer(wantItem, selectedInventoryList);
    if (orderIds == null) {
      return;
    }

    /// 发送报价
    final success = await sendSellTradeOfferForOrder(orderIds);
    if (success) {
      EventTrackerSelling.supplyGuideTokenConfirm(
          hashName: wantItem.marketHashName,
          price: wantItem.localUnitPrice.toDouble(),
          pieces: wantItem.remainNum ?? 0);
      presentSteamConfirmTokenDialog(
        context,
        total: selectedInventoryList.length,
        success: orderIds.length,
      );
    }
  }

  /// 发送出售订单的报价
  Future<bool> sendSellTradeOfferForOrder(List<String> orderIds) async {
    final orderId = orderIds.join(",");

    /// 开始发送报价流程
    context.showLoading();

    /// 检查是否需要客户端发送。❗️ 供应只支持客户端发送报价
    // bool needsSendTradeOffer = true;
    // try {
    //   needsSendTradeOffer =
    //       await OrderService.getOrderTradeOfferSender(orderId) ==
    //           OrderTradeOfferSender.client;
    // } catch (e) {
    //   context.hideLoading();
    //
    //   /// 处理特殊情况
    //   if (e is Response<dynamic>) {
    //     final checker = RequirementChecker.only(
    //       items: [
    //         RequirementItem.account,
    //         RequirementItem.steamTradeAble,
    //         RequirementItem.partnerSteamTradeAble,
    //         RequirementItem.wantNotExist,
    //       ],
    //     );
    //     final anyChecker = await checker.check(response: e);
    //     if (anyChecker != null) {
    //       await anyChecker.process(context);
    //       return false;
    //     }
    //   }
    //
    //   /// 根据用户选择是否重试
    //   final retry =
    //       await presentFailedRequireTryDialog(context, e.asErrorString());
    //   if (retry == true) {
    //     /// 重试不在提示是否发送报价
    //     return sendSellTradeOfferForOrder(orderIds);
    //   }
    //
    //   /// 之前提示了是否重试的弹窗，这里不在提示失败
    //   return false;
    // }
    //
    // /// 服务器返回不需要客户端发送报价，直接提示成功
    // if (!needsSendTradeOffer) {
    //   context.hideLoading();
    //   // TODO: 无需发送报价的如何提示？
    //   return true;
    // }

    /// 获取发送报价需要的数据
    TradeOfferRequest? tradeOfferRequest;
    try {
      tradeOfferRequest = await OrderService.prepareSendingTradeOffer(orderId);
    } catch (e) {
      context.hideLoading();
      if (e is Response<dynamic>) {
        final checker = RequirementChecker.only(
          items: [
            RequirementItem.account,
            RequirementItem.buy,
            RequirementItem.steamCookie,
            RequirementItem.tradeOfferBuffer,
            RequirementItem.steamTradeAble,
            RequirementItem.partnerSteamTradeAble,
            RequirementItem.steamTradeLink,
            RequirementItem.steamInventoryPublic,
            RequirementItem.steamRegisterTime,
            RequirementItem.steamGuard,
          ],
        );
        final anyChecker = await checker.check(response: e);
        if (anyChecker != null) {
          final ret = await anyChecker.process(context);

          /// 更新cookie成功后自动再次报价
          if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
            final updated = await context.router
                .pushNamed<SteamInfoPageResult>(RouteName.steamUpdateCookie);
            if (updated is SteamInfoPageSuccessResult) {
              return sendSellTradeOfferForOrder(orderIds);
            }
          }
          return false;
        }
      }
      await presentWantOfferFailDialog(context, message: e.asErrorString());
      return false;
    }

    /// 开始发送报价
    try {
      final success = await OrderService.sendOrderTradeOffer(
        orderId: orderId,
        metaData: tradeOfferRequest,
        isBuy: false,
      );
      context.hideLoading();
      if (success) {
        eventBusUtil.emit(WantOfferSuccessEvent());
        return true;
      }
      await presentWantOfferFailDialog(context,
          message: S.current.unknownError);
      return false;
    } catch (e) {
      if (!mounted) {
        return false;
      }
      context.hideLoading();
      await presentWantOfferFailDialog(context, message: e.asErrorString());
      return false;
    }
  }

  /// 向服务器确认供应. 返回成功的订单id以及物品id
  Future<List<String>?> _confirmSellToServer(
      Wanted wantItem, List<SteamInventoryWrapper> items) async {
    context.showLoading();
    try {
      final offerResp = await BaseNetWork.instance.openapi
          .getWantedApi()
          .supplyWanted(
            wantedSupplyParams: WantedSupplyParams(
              (b) => b
                ..wantedId = wantItem.id
                ..appAssets = ListBuilder<String>(items.map((e) => e.appAsset)),
            ),
          );
      context.hideLoading();
      if (offerResp.data!.code != 0) {
        final checker = RequirementChecker.only(items: [
          RequirementItem.account,
          RequirementItem.offer,
          RequirementItem.steamCookie,
          RequirementItem.steamApiKey,
          RequirementItem.wantNotExist,
          RequirementItem.steamTradeLink,
          RequirementItem.steamInventoryPublic,
          RequirementItem.steamRegisterTime,
          RequirementItem.steamGuard,
        ]);
        final anyChecker = await checker.check(response: offerResp);
        if (anyChecker != null) {
          final ret = await anyChecker.process(context);
          if (anyChecker is WantNotExistChecker) {
            eventBusUtil.emit(WantNotExistEvent());
          }
          if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
            context.router.pushNamed(RouteName.steamUpdateCookie);
          }
        } else {
          toastInfo(offerResp.data!.msg ?? S.current.unknownError);
        }
        return null;
      }

      return offerResp.data!.data!.orderIds!.toList();
    } catch (e) {
      context.hideLoading();
      final checker = WantNotExistChecker();
      final match = await checker.match(error: e);
      if (match) {
        eventBusUtil.emit(WantNotExistEvent());
        await checker.process(context);
        return null;
      }

      /// 根据用户选择是否重试
      final retry =
          await presentFailedRequireTryDialog(context, e.asErrorString());
      if (retry == true) {
        /// 重试不在提示是否发送报价
        return _confirmSellToServer(wantItem, items);
      }
      return null;
    }
  }

  Future<bool> _confirmInventory(List<SteamInventoryWrapper> items) async {
    final confirm =
        await presentWantOfferConfirmDialog(context, selected: items);
    return confirm == true;
  }

  /// 打开供应库存页选择
  Future<List<SteamInventoryWrapper>?> _choseInventoryToWant(Wanted item) {
    // 上报供应弹窗显示
    EventTrackerSelling.supplyPanelShow();
    return ModalBottomSheet<List<SteamInventoryWrapper>>(
      heightFactor: 0.8,
      builder: (BuildContext sheetContext) => ReadyWantPage(
        item: item,
        onFinished: (items) async {
          ModalBottomSheet.dismiss(sheetContext, items);
        },
      ),
    ).present(context);
  }
}
