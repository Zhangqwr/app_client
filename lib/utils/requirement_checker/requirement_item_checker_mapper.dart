import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';

extension Mapper on RequirementItem {
  RequirementItemChecker<dynamic> toProcessor() {
    switch (this) {
      case RequirementItem.login:
        return LoginChecker();
      case RequirementItem.account:
        return AccountChecker();
      case RequirementItem.buy:
        return BuyChecker();
      case RequirementItem.offer:
        return OfferChecker();
      case RequirementItem.steamApiKey:
        return SteamApiKeyChecker();
      case RequirementItem.steamTradeLink:
        return SteamTradeLinkChecker();
      case RequirementItem.steamInventoryPublic:
        return SteamInventoryPublicChecker();
      case RequirementItem.steamCookie:
        return SteamCookieChecker();
      case RequirementItem.inventoryBuffer:
        return InventoryBufferChecker();
      case RequirementItem.orderCountBuffer:
        return OrderBufferChecker();
      case RequirementItem.withdrawCountBuffer:
        return WithdrawBufferChecker();
      case RequirementItem.tradeOfferBuffer:
        return TradeOfferBufferChecker();
      case RequirementItem.accessoryWantBuffer:
        return AccessoryWantBufferChecker();
      case RequirementItem.waitingPayBuffer:
        return PaymentBufferChecker();
      case RequirementItem.shop:
        return ShopChecker();
      case RequirementItem.balance:
        return BalanceChecker();
      case RequirementItem.cashBalance:
        return CashBalanceChecker();
      case RequirementItem.shopOffline:
        return ShopOfflineChecker();
      case RequirementItem.steamTradeAble:
        return SteamTradeAbleChecker();
      case RequirementItem.partnerSteamTradeAble:
        return SteamPartnerTradeAbleChecker();
      case RequirementItem.marketNotExist:
        return MarketNotExistChecker();
      case RequirementItem.wantNotExist:
        return WantNotExistChecker();
      case RequirementItem.steamAllInfo:
        return SteamAllInfoChecker();
      case RequirementItem.shopSellingBuffer:
        return ShopSellingBufferChecker();
      case RequirementItem.steamRegisterTime:
        return SteamRegisterTimeChecker();
      case RequirementItem.phoneBinding:
        return PhoneBindingChecker();
      case RequirementItem.orderNotExist:
        return OrderNotExistChecker();
      case RequirementItem.steamGuard:
        return SteamGuardChecker();
      case RequirementItem.serverMessage:
        return ServerMessageChecker();
      case RequirementItem.justPrompt:
        return JustPromptChecker();
    }
  }
}
