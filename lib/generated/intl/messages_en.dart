// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(num) => "${num} days ago";

  static String m1(num) => "${num} hours ago";

  static String m2(num) => "${num} minutes ago";

  static String m3(num) => "${num} years ago";

  static String m4(name) => "Relative to ${name}";

  static String m5(time) =>
      "After payment successfully, please send Steam offer within 5 minutes, the seller will ship the items within ${time}";

  static String m6(minutes) =>
      "${minutes} after the order is established, you can cancel the order. Please wait patiently for the seller to deliver.";

  static String m7(param1, param2) =>
      "Successful price change ${param1} piece, failed ${param2} piece";

  static String m8(param1) =>
      "Confirm to off sale the selected item ? (total ${param1})";

  static String m9(name) => "Language ${name}";

  static String m10(num) => "${num}purchase order";

  static String m11(param1, param2) =>
      "Total purchase ${param1} pieces, completed ${param2} pieces, terminate order or not?";

  static String m12(error) => "${error}";

  static String m13(name) => "Switch to ${name}";

  static String m14(userAgreement, privacyPolicy, cookiePolicy) =>
      "For more information, see our ${userAgreement}&${privacyPolicy} and ${cookiePolicy}";

  static String m15(length) => "Please enter ${length}  bank account number";

  static String m16(object) => "Please enter your ${object}";

  static String m17(name) => "This item has been purchased by ${name}";

  static String m18(num) => "A total of ${num} items were transacted";

  static String m19(min, max) => "2.The recharge limit is ${min}~${max}.";

  static String m20(min, max) =>
      "2. Each recharge limit is ${min} - ${max} USD";

  static String m21(count, amount) =>
      "A total of ${count} pieces, pre revenue ${amount}";

  static String m22(days) =>
      "It has been submitted and is expected to arrive within ${days}";

  static String m23(param1, param2) =>
      "${param1} successfully removed, ${param2} failed";

  static String m24(param1, param2) => "${param1} , s ${param2}";

  static String m25(param1, param2) =>
      "${param1} pieces successfully on sale, ${param2} pieces failed";

  static String m26(number) => "${number} items in total";

  static String m27(time) =>
      "1. After the seller has initiated the supply offer, you (the purchaser) shall accept the offer within ${time}.";

  static String m28(code) => "Exteriorvalue: ${code}";

  static String m29(code) => "Design templates:${code}";

  static String m30(code) => "Skin number:${code}";

  static String m31(code) => "Your friend\'s invite code：${code}";

  static String m32(number) =>
      "****You have received ${number} lucky draw opportunities";

  static String m33(min, max, rate, min_fee) =>
      "1. Withdrawal limit ${min}~${max}, withdrawal rate ${rate}% minimum  ${min_fee}, rounded up;";

  static String m34(count, day) =>
      "2. The maximum number of withdrawals in a single day is ${count} times, and the account will be received within ${day} days after the withdrawal;";

  static String m35(count) =>
      "You currently have (${count}) offers to be received waiting to be processed. Please process them as soon as possible.";

  static String m36(count) =>
      "You currently have (${count}) offers to be received waiting to be processed. Please process them as soon as possible.";

  static String m37(time) =>
      "After the buyer buys, you need to respond to the offer at ${time}";

  static String m38(Account) =>
      "Your bound Steam account [${Account}] has been detected to be unavailable for trading. Unable to use the Buy, stock, Purchase, Supply functions";

  static String m39(code) => "your invitation code：${code}";

  static String m40(url) => "your invitation link：${url}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "IKnow": MessageLookupByLibrary.simpleMessage("I got it!"),
        "Resend": MessageLookupByLibrary.simpleMessage("Resend"),
        "abortAllTradeOfferProcessing":
            MessageLookupByLibrary.simpleMessage("Terminate offer"),
        "abortTradeOfferPleaseWait": MessageLookupByLibrary.simpleMessage(
            "Terminating offer, please wait"),
        "aboutUs": MessageLookupByLibrary.simpleMessage("About us"),
        "abrasion": MessageLookupByLibrary.simpleMessage("Exterior value"),
        "accessoryWanting":
            MessageLookupByLibrary.simpleMessage("item is being purchased"),
        "accessoryWantingPleaseTerminalIt": MessageLookupByLibrary.simpleMessage(
            "There is a maximum of one purchase order for the item. Please terminate before launching a new purchase order."),
        "accountBalanceSymbol":
            MessageLookupByLibrary.simpleMessage("Account balance (THB)"),
        "accountExceptionContactCustomerService":
            MessageLookupByLibrary.simpleMessage(
                "The account is abnormal. Please contact customer service"),
        "accountForbidden":
            MessageLookupByLibrary.simpleMessage("Account banned"),
        "accountFrozenSymbol":
            MessageLookupByLibrary.simpleMessage("Frozen balance (THB)"),
        "accountMsg":
            MessageLookupByLibrary.simpleMessage("Account information"),
        "accountViolationRemindMsg": MessageLookupByLibrary.simpleMessage(
            "We detected that your account has been violated and the supply function has been blocked. Please try again later"),
        "add": MessageLookupByLibrary.simpleMessage("Add"),
        "agentSpecialArea":
            MessageLookupByLibrary.simpleMessage("Special area for agents"),
        "agoDays": m0,
        "agoHours": m1,
        "agoMinutes": m2,
        "agoYears": m3,
        "agreementTips": MessageLookupByLibrary.simpleMessage(
            "By sign in or sign up you agree to the terms."),
        "aliPay": MessageLookupByLibrary.simpleMessage("AliPay"),
        "all": MessageLookupByLibrary.simpleMessage("All"),
        "allGame": MessageLookupByLibrary.simpleMessage("All Games"),
        "allHadRead":
            MessageLookupByLibrary.simpleMessage("All have been read"),
        "allSelect": MessageLookupByLibrary.simpleMessage("Select all"),
        "allSelling": MessageLookupByLibrary.simpleMessage("Sell"),
        "allowCookie": MessageLookupByLibrary.simpleMessage("Allow cookies"),
        "and": MessageLookupByLibrary.simpleMessage("And"),
        "anniversary": MessageLookupByLibrary.simpleMessage("Anniversary"),
        "appDownload": MessageLookupByLibrary.simpleMessage("APP download"),
        "appName": MessageLookupByLibrary.simpleMessage("APPName"),
        "appearance": MessageLookupByLibrary.simpleMessage("Exterior"),
        "applePay": MessageLookupByLibrary.simpleMessage("Apple Pay"),
        "artist": MessageLookupByLibrary.simpleMessage("Artist"),
        "autoOpen": MessageLookupByLibrary.simpleMessage("Auto Pop-Up"),
        "autoProcessAllTradeOffer": MessageLookupByLibrary.simpleMessage(
            "Auto processing of all offers"),
        "autoReceiveDisabled":
            MessageLookupByLibrary.simpleMessage("Automatic receipt is closed"),
        "autoReceiveEnabled":
            MessageLookupByLibrary.simpleMessage("Auto Receipt Enabled"),
        "autoReceiveGoAppTips": MessageLookupByLibrary.simpleMessage(
            "Please scan the QR code, download the CS2GO APP, click \"Settings\" in the \"offer Center\" at the top right of the mall, open the automatic receipt function, and update the steam cookie information."),
        "autoReceiveGoods":
            MessageLookupByLibrary.simpleMessage("Automatic receipt"),
        "autoReceiveGoodsDescription": MessageLookupByLibrary.simpleMessage(
            "Automatic Receipt Description"),
        "autoReceiveGoodsDialogTip": MessageLookupByLibrary.simpleMessage(
            "After automatic receipt is enabled, the order system that the seller sends an offer will automatically receive goods"),
        "autoReceiveGoodsTips": MessageLookupByLibrary.simpleMessage(
            "After the order is opened, the seller does not need to manually receive the offer. The system automatically receives the items. After the steam login fails, it will automatically close."),
        "avatar": MessageLookupByLibrary.simpleMessage("Profile"),
        "award": MessageLookupByLibrary.simpleMessage("Award"),
        "backToPreviousStep":
            MessageLookupByLibrary.simpleMessage("Go back to previous step"),
        "balance": MessageLookupByLibrary.simpleMessage("Balance"),
        "balanceDesc": MessageLookupByLibrary.simpleMessage(
            "The balance is obtained by recharging and can only be used for item purchase, not withdrawal"),
        "balanceFrozen": MessageLookupByLibrary.simpleMessage("Frozen balance"),
        "balanceFrozenDesc": MessageLookupByLibrary.simpleMessage(
            "Contains the balance of the purchase request and purchase order in progress, Including withdrawable and non withdrawable balances"),
        "balanceFrozenUsDesc": MessageLookupByLibrary.simpleMessage(
            "Include balance of purchase order in progress"),
        "balanceNoWithdrawal":
            MessageLookupByLibrary.simpleMessage("Balance non-withdrawals."),
        "balanceNoWithdrawalDesc": MessageLookupByLibrary.simpleMessage(
            "The balance is obtained by recharging and can only be used for item purchase, not withdrawal (this balance is preferred for balance expenditure)"),
        "balanceNotEnough":
            MessageLookupByLibrary.simpleMessage("Lack of balance"),
        "balancePay": MessageLookupByLibrary.simpleMessage("BalancePay"),
        "balanceWithdrawal":
            MessageLookupByLibrary.simpleMessage("Balance can be withdrawn."),
        "balanceWithdrawalDesc": MessageLookupByLibrary.simpleMessage(
            "The balance is obtained by selling items, which can be withdrawn."),
        "banCookie": MessageLookupByLibrary.simpleMessage("Prohibit Cookies"),
        "bankAgent": MessageLookupByLibrary.simpleMessage("Bank agent"),
        "bankCard": MessageLookupByLibrary.simpleMessage("Bank card"),
        "bankCardNumber":
            MessageLookupByLibrary.simpleMessage("Bank account number"),
        "bankcardNumberError": MessageLookupByLibrary.simpleMessage(
            "The bank account is incorrect"),
        "beRelativeToUsedForPriceRelations": m4,
        "bindPhoneDescribe": MessageLookupByLibrary.simpleMessage(
            "In order to inform you of the delivery in time, please bind the phone number."),
        "bindPhoneDescribeDetailed": MessageLookupByLibrary.simpleMessage(
            "Your phone number will only be used to receive transaction information. CS2GO will not use your phone number to request your Steam account or other information."),
        "bindPhoneInputCodeDescribe": MessageLookupByLibrary.simpleMessage(
            "Please enter the SMS verification code"),
        "bindPhoneNumber":
            MessageLookupByLibrary.simpleMessage("Binding phone number"),
        "bindPhoneNumberError": MessageLookupByLibrary.simpleMessage(
            "Failed to bind the phone number"),
        "bindPhoneNumberSuc": MessageLookupByLibrary.simpleMessage(
            "The phone number is bound successfully."),
        "bindPhoneRemindMsg": MessageLookupByLibrary.simpleMessage(
            "Will be used to inform you of your account number and transaction information"),
        "bindSteam": MessageLookupByLibrary.simpleMessage("Bind to the Steam"),
        "bindSteamApiKey":
            MessageLookupByLibrary.simpleMessage("Bind to the Steam API KEY"),
        "bindSteamHadProblemRemind": MessageLookupByLibrary.simpleMessage(
            "Having problems binding to Steam? Please go to \"Help Center\" \"Problem Feedback\" for feedback"),
        "bindSteamTradeLink": MessageLookupByLibrary.simpleMessage(
            "Bind to the Steam trade link"),
        "bindingSucceeded":
            MessageLookupByLibrary.simpleMessage("Bind successfully"),
        "buyDqfPaymentNotice": MessageLookupByLibrary.simpleMessage(
            "After you payment, the seller will deliver  the items within 12 hours, and you need to receive it within 12 hours."),
        "buyError": MessageLookupByLibrary.simpleMessage("Buy  failure"),
        "buyFlow": MessageLookupByLibrary.simpleMessage("How to buy csgo skin"),
        "buyForbidden":
            MessageLookupByLibrary.simpleMessage("The purchase was banned"),
        "buyOrder": MessageLookupByLibrary.simpleMessage("Buy order"),
        "buyOrderWaitPay":
            MessageLookupByLibrary.simpleMessage("Orders wait to pay"),
        "buyOrderWaitPayDesc": MessageLookupByLibrary.simpleMessage(
            "You current have orders wait to pay, please go to pay."),
        "buyPaymentNotice": m5,
        "buyPrice": MessageLookupByLibrary.simpleMessage("Buy price"),
        "buySuc": MessageLookupByLibrary.simpleMessage("Buy successfully"),
        "buyTips": MessageLookupByLibrary.simpleMessage("Buy tips"),
        "buyTips1": MessageLookupByLibrary.simpleMessage(
            "1. After you sending the trade offer, the seller will respond it within 12 hours."),
        "buyTips2": MessageLookupByLibrary.simpleMessage(
            "2. Seller malicious cancellation,modification, timeout will be punished by the system,  and the payment will be refunded the way it came."),
        "buyTips3": MessageLookupByLibrary.simpleMessage(
            "3. If you want to cancel the offer, please cancel it within 30 minutes after payment, otherwise you will be punished by the system."),
        "buyTips4": MessageLookupByLibrary.simpleMessage(
            "*After the seller responds to the offer, you do not need to confirm it. Please do not accept the seller\'s modified Steam offer."),
        "buyTips5": MessageLookupByLibrary.simpleMessage(
            "1. After buying, the seller will send the offer within 12 hours."),
        "buyTips6": MessageLookupByLibrary.simpleMessage(
            "2. Buyer will be punished by the system for malicious cancellations, timeouts and modify offers."),
        "buyTips7": MessageLookupByLibrary.simpleMessage(
            "*After the seller send offer,  you have to confirm the it within 12 hours.  Please pay attention to the message notification."),
        "buyer": MessageLookupByLibrary.simpleMessage("Buyer"),
        "buyerAccountError":
            MessageLookupByLibrary.simpleMessage("Buyer account is abnormal"),
        "buyerCancelOrder":
            MessageLookupByLibrary.simpleMessage("Buyer cancels order"),
        "buyerCancelTrade":
            MessageLookupByLibrary.simpleMessage("Buyer cancels the offer"),
        "buyerConfirm":
            MessageLookupByLibrary.simpleMessage("Buyer confirmation"),
        "buyerJoinSteam":
            MessageLookupByLibrary.simpleMessage("Buyer join Steam："),
        "buyerReceiveTimeout": MessageLookupByLibrary.simpleMessage(
            "Buyers take time out in receiving it."),
        "buyerSendOfferFailed": MessageLookupByLibrary.simpleMessage(
            "Buyer failed to send the offer"),
        "buyerSendOfferTimeout":
            MessageLookupByLibrary.simpleMessage("Buyer send offer timeout"),
        "canLoadingText":
            MessageLookupByLibrary.simpleMessage("Release to load more"),
        "canRefreshText":
            MessageLookupByLibrary.simpleMessage("Release to refresh"),
        "canSeeInBuyList":
            MessageLookupByLibrary.simpleMessage("Go to buy list to see"),
        "canSeeInSellList":
            MessageLookupByLibrary.simpleMessage("Go to the Sale list to see"),
        "canTwoLevelText": MessageLookupByLibrary.simpleMessage(
            "Release to enter secondfloor"),
        "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "cancelDQFOrderConfirmTips": MessageLookupByLibrary.simpleMessage(
            "After confirmation, we will apply to cancel the order. If the cancellation is successful, we will change the order status and refund."),
        "cancelOrder": MessageLookupByLibrary.simpleMessage("Cancel order"),
        "cancelOrderConfirmTips": MessageLookupByLibrary.simpleMessage(
            "After confirmation, you need to manually cancel the transaction quotation. If the cancellation is successful, change the order status and refund."),
        "cancelOrderDidSummitTips": MessageLookupByLibrary.simpleMessage(
            "We will help you apply for cancellation of the order. If the order is successfully cancelled, it will be closed and refunded to the balance. Please be patient"),
        "cancelOrderTips": m6,
        "cancelPay": MessageLookupByLibrary.simpleMessage("Cancel the payment"),
        "cancelled": MessageLookupByLibrary.simpleMessage("Cancelled"),
        "cancelling":
            MessageLookupByLibrary.simpleMessage("Cancellation applied"),
        "cancellingByBuyer": MessageLookupByLibrary.simpleMessage(
            "Buyer has applied for cancellation"),
        "cancellingBySeller": MessageLookupByLibrary.simpleMessage(
            "The seller has applied for cancellation"),
        "cannotSellWhenShopOffline": MessageLookupByLibrary.simpleMessage(
            "The store is offline, and new items cannot be put on sale. Please open the store status and put on sale again."),
        "carefullyOrnaments":
            MessageLookupByLibrary.simpleMessage("Selection of items"),
        "carefullyOrnamentsTitle":
            MessageLookupByLibrary.simpleMessage("Item screening"),
        "cashBalanceOutRange": MessageLookupByLibrary.simpleMessage(
            "The withdrawal balance is out of the range"),
        "changNewPhone": MessageLookupByLibrary.simpleMessage(
            "Please inter your new phone number"),
        "changePhone":
            MessageLookupByLibrary.simpleMessage("Change phone number"),
        "changePriceResultNumberNotice": m7,
        "changeThePrice": MessageLookupByLibrary.simpleMessage("Change price"),
        "changeVerify": MessageLookupByLibrary.simpleMessage(
            "For your account safety, please verify your ID before change binding"),
        "changesAmount": MessageLookupByLibrary.simpleMessage("Change amount"),
        "check": MessageLookupByLibrary.simpleMessage("Check"),
        "checkBuyerMsgAndWaitBuyerReceive": MessageLookupByLibrary.simpleMessage(
            "Pay attention to check the buyer\'s Steam information, after confirmation, please wait for the buyer to accept the offer"),
        "checkNothing": MessageLookupByLibrary.simpleMessage("No results"),
        "clickToAudition":
            MessageLookupByLibrary.simpleMessage("Click to audition"),
        "clickToBuy": MessageLookupByLibrary.simpleMessage("Click to buy"),
        "clickToView": MessageLookupByLibrary.simpleMessage("Click to view"),
        "clickToViewDetails":
            MessageLookupByLibrary.simpleMessage("Click for details"),
        "close": MessageLookupByLibrary.simpleMessage("Close"),
        "clothChapter": MessageLookupByLibrary.simpleMessage("Patch"),
        "codeMessage": MessageLookupByLibrary.simpleMessage(
            "The verification code has been sent to phone"),
        "codeVerification":
            MessageLookupByLibrary.simpleMessage("Verification code"),
        "codeVerificationHadSend":
            MessageLookupByLibrary.simpleMessage("Verification code is sent"),
        "codeVerificationSendError": MessageLookupByLibrary.simpleMessage(
            "Fail to send verification code"),
        "comeinStock": MessageLookupByLibrary.simpleMessage("items in stock"),
        "commonBtnTitleBack": MessageLookupByLibrary.simpleMessage("Return"),
        "commonBtnTitleBuy": MessageLookupByLibrary.simpleMessage("Buy"),
        "commonBtnTitleCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "commonBtnTitleChangePrice":
            MessageLookupByLibrary.simpleMessage("Change the price"),
        "commonBtnTitleConfirm":
            MessageLookupByLibrary.simpleMessage("Confirm"),
        "commonBtnTitleDealHistory":
            MessageLookupByLibrary.simpleMessage("Deal history"),
        "commonBtnTitleHistoricalTrend":
            MessageLookupByLibrary.simpleMessage("Historical trend"),
        "commonBtnTitleReset": MessageLookupByLibrary.simpleMessage("Reset"),
        "commonBtnTitleSell": MessageLookupByLibrary.simpleMessage("Sell"),
        "commonBtnTitleSupply": MessageLookupByLibrary.simpleMessage("Supply"),
        "commonBtnTitleSure": MessageLookupByLibrary.simpleMessage("Confirm"),
        "commonBtnTitleTermination":
            MessageLookupByLibrary.simpleMessage("Termination"),
        "commonBtnTitleToMarket":
            MessageLookupByLibrary.simpleMessage("Go to the market"),
        "commonBtnTitleToMarketShort":
            MessageLookupByLibrary.simpleMessage("Go to Market"),
        "commonBtnTitleWant": MessageLookupByLibrary.simpleMessage("Purchase"),
        "compareShort": MessageLookupByLibrary.simpleMessage("vs"),
        "comparison": MessageLookupByLibrary.simpleMessage("Comparison"),
        "complete": MessageLookupByLibrary.simpleMessage("Complete"),
        "completeSetup": MessageLookupByLibrary.simpleMessage("Complete setup"),
        "confirmBinding":
            MessageLookupByLibrary.simpleMessage("Confirm the binding"),
        "confirmCancel":
            MessageLookupByLibrary.simpleMessage("Confirm to cancel"),
        "confirmChangePrice":
            MessageLookupByLibrary.simpleMessage("Confirm the change of price"),
        "confirmDownTheShelvesSelectedGoods": m8,
        "confirmOffer": MessageLookupByLibrary.simpleMessage("Confirm offer"),
        "confirmPay": MessageLookupByLibrary.simpleMessage("Confirm to pay"),
        "confirmPhoneNumber":
            MessageLookupByLibrary.simpleMessage("Confirm phone number"),
        "confirmProvide":
            MessageLookupByLibrary.simpleMessage("Confirm supply"),
        "confirmSell": MessageLookupByLibrary.simpleMessage("Confirm on sale"),
        "confirmSteamJoinTimeTip": MessageLookupByLibrary.simpleMessage(
            "Please check the buyer\'s date one by one to avoid fraud."),
        "confirmTermination":
            MessageLookupByLibrary.simpleMessage("Confirm Termination"),
        "confirmToWithdraw":
            MessageLookupByLibrary.simpleMessage("Confirm withdraw"),
        "confirmToken": MessageLookupByLibrary.simpleMessage(
            "Please confirm your token now"),
        "confirmVerificationCode":
            MessageLookupByLibrary.simpleMessage("Confirm verification code"),
        "confirmWant":
            MessageLookupByLibrary.simpleMessage("Confirm the purchase order"),
        "connectServerTimeout":
            MessageLookupByLibrary.simpleMessage("Connect to server timeout"),
        "contactCustomerService": MessageLookupByLibrary.simpleMessage(
            "Contact the customer service"),
        "continueInApp": MessageLookupByLibrary.simpleMessage(
            "Please complete the following operations in the APP"),
        "continueLearning":
            MessageLookupByLibrary.simpleMessage("Continue to learn"),
        "continueOnSell":
            MessageLookupByLibrary.simpleMessage("To continue on sell"),
        "continuePay": MessageLookupByLibrary.simpleMessage("Continue to pay"),
        "continuePaymentTip": MessageLookupByLibrary.simpleMessage(
            "In the personal center「Buyer center」-「Buy order」can continue to pay"),
        "contractDamage":
            MessageLookupByLibrary.simpleMessage("Contract damage"),
        "cookieClause":
            MessageLookupByLibrary.simpleMessage("Terms of Cookies"),
        "cookieFeature": MessageLookupByLibrary.simpleMessage(
            "However, you may not be able to use all the features of the website."),
        "cookiePolicy": MessageLookupByLibrary.simpleMessage("Cookie policy"),
        "cookiePolicys": MessageLookupByLibrary.simpleMessage("Cookie Policy"),
        "cookiePrivacyPolicy":
            MessageLookupByLibrary.simpleMessage("Privacy Policy"),
        "cookieTitle": MessageLookupByLibrary.simpleMessage(
            "We use cookies and technical tools to analyze the traffic of this website and enhance your experience. If you prohibit cookies, it will not affect the normal operation of the website,"),
        "cookieUserAgreement":
            MessageLookupByLibrary.simpleMessage("User Agreement"),
        "copy": MessageLookupByLibrary.simpleMessage("Copy"),
        "copyFail": MessageLookupByLibrary.simpleMessage("Copy failed"),
        "copySuc": MessageLookupByLibrary.simpleMessage("Copy successfully"),
        "copyright": MessageLookupByLibrary.simpleMessage(
            "Powered by Steam. Not affiliated with Valve Corp"),
        "createWantResultToast": MessageLookupByLibrary.simpleMessage(
            "Create purchase order successfully"),
        "csgoInventoryFullPleaseCleanFirst": MessageLookupByLibrary.simpleMessage(
            "Steam csgo stock has reached the upper limit, please clear the stock before making any purchase. (Please go to the items shelf page to refresh the inventory after cleaning)"),
        "currencySymbol": MessageLookupByLibrary.simpleMessage("\$"),
        "currentHighest":
            MessageLookupByLibrary.simpleMessage("Current highest"),
        "currentLanguage": m9,
        "currentSelling":
            MessageLookupByLibrary.simpleMessage("Current selling"),
        "currentSellingNum": MessageLookupByLibrary.simpleMessage("On sell"),
        "currentVersionNumber":
            MessageLookupByLibrary.simpleMessage("Current version"),
        "currentWanting":
            MessageLookupByLibrary.simpleMessage("Current purchase order"),
        "currentWantingNum": m10,
        "custom": MessageLookupByLibrary.simpleMessage("Custom"),
        "customExterior":
            MessageLookupByLibrary.simpleMessage("Custom Exterior"),
        "customFadePhase":
            MessageLookupByLibrary.simpleMessage("Custom Fade section"),
        "customerServiceCenter":
            MessageLookupByLibrary.simpleMessage("Customer Service"),
        "dataNotFound":
            MessageLookupByLibrary.simpleMessage("Data does not exist"),
        "day": MessageLookupByLibrary.simpleMessage("Day"),
        "deSelling": MessageLookupByLibrary.simpleMessage("Off sale"),
        "deSellingFail":
            MessageLookupByLibrary.simpleMessage("Off sale failed"),
        "decreaseRange": MessageLookupByLibrary.simpleMessage("Decrease range"),
        "degreeWear": MessageLookupByLibrary.simpleMessage("Exterior"),
        "discountLoans": MessageLookupByLibrary.simpleMessage("Discount"),
        "discountRank": MessageLookupByLibrary.simpleMessage("Discount rank"),
        "doYouPaied":
            MessageLookupByLibrary.simpleMessage("Is your payment completed?"),
        "downTheShelves": MessageLookupByLibrary.simpleMessage("Off sale"),
        "downTheShelvesConfirm":
            MessageLookupByLibrary.simpleMessage("Off sale confirm"),
        "downloadApp": MessageLookupByLibrary.simpleMessage("Download APP"),
        "downloadNow": MessageLookupByLibrary.simpleMessage("Download now"),
        "dqfBuySuccessMessage": MessageLookupByLibrary.simpleMessage(
            "The seller will send the offer within 12 hours, you need to confirm it within 12 hours after the seller send the offer, please pay attention to the message notification."),
        "endDistance": MessageLookupByLibrary.simpleMessage("From End"),
        "endWantingToolTips": m11,
        "error": m12,
        "errorTipsVerificationCodePleaseInputAgain":
            MessageLookupByLibrary.simpleMessage(
                "The verification code is incorrect. Please try again."),
        "estimatePrice": MessageLookupByLibrary.simpleMessage("Values"),
        "estimatedUnfreezingBalance":
            MessageLookupByLibrary.simpleMessage("Estimated unfrozen balance:"),
        "estimatedWithdraw":
            MessageLookupByLibrary.simpleMessage("Expected arrival of account"),
        "exchangeCode": MessageLookupByLibrary.simpleMessage("Redeem Code"),
        "exchangeSubmit":
            MessageLookupByLibrary.simpleMessage("Confirm redeem"),
        "expired": MessageLookupByLibrary.simpleMessage("expired"),
        "expiresTime": MessageLookupByLibrary.simpleMessage("Expires time"),
        "fail": MessageLookupByLibrary.simpleMessage("Failed"),
        "failedPleaseTryOrNot": MessageLookupByLibrary.simpleMessage(
            "The operation failure, try it again?"),
        "failedToGetPleaseTryAgain": MessageLookupByLibrary.simpleMessage(
            "Failed to get, please try again."),
        "failureExchange":
            MessageLookupByLibrary.simpleMessage("Removal failed"),
        "fasterSellPrice":
            MessageLookupByLibrary.simpleMessage("Faster selling price"),
        "fastestSellPrice":
            MessageLookupByLibrary.simpleMessage("Fast selling price"),
        "fillInfo": MessageLookupByLibrary.simpleMessage("Fill now"),
        "filterSortAbrasionAscending":
            MessageLookupByLibrary.simpleMessage("Highest float"),
        "filterSortAbrasionDescending":
            MessageLookupByLibrary.simpleMessage("Lowest float"),
        "filterSortDefault":
            MessageLookupByLibrary.simpleMessage("Default sort"),
        "filterSortLastedRelease":
            MessageLookupByLibrary.simpleMessage("Latest"),
        "filterSortPriceAscending":
            MessageLookupByLibrary.simpleMessage("Lowest price"),
        "filterSortPriceDescending":
            MessageLookupByLibrary.simpleMessage("Highest price"),
        "fixAPrice": MessageLookupByLibrary.simpleMessage("Fix a price"),
        "flowDetails":
            MessageLookupByLibrary.simpleMessage("History Of Transactions"),
        "follow": MessageLookupByLibrary.simpleMessage("Follow"),
        "fromSteamRelease":
            MessageLookupByLibrary.simpleMessage("On sale in Steam"),
        "functionUnderDevelopment":
            MessageLookupByLibrary.simpleMessage("Function under development"),
        "getApiKeyFail":
            MessageLookupByLibrary.simpleMessage("Failed to get the API KEY"),
        "getApiKeyReasonTips": MessageLookupByLibrary.simpleMessage(
            "The seller is required to disclose inventory and provide Steam API KEY for trade offer detection. API KEY can query and cancel trade offers, but cannot create and accept offers."),
        "getApiKeySuccess": MessageLookupByLibrary.simpleMessage(
            "Get the API KEY successfully"),
        "getCodeVerification":
            MessageLookupByLibrary.simpleMessage("Send verification code"),
        "getSteamInfoRemindFirst": MessageLookupByLibrary.simpleMessage(
            "1. If you haven\'t created an API KEY before, click Get and go to Settings (\$5 recharge required with Steam Marketplace)."),
        "getSteamInfoRemindHighlight": MessageLookupByLibrary.simpleMessage(
            "Please also pay attention not to click on the links of other sites, to prevent the API KEY from being hijacked"),
        "getSteamInfoRemindSecond": MessageLookupByLibrary.simpleMessage(
            "2. The Steam account must be bound with a token for more than 7 days"),
        "getTradeOfferLinkFail": MessageLookupByLibrary.simpleMessage(
            "Failed to get the trade link"),
        "getTradeOfferLinkSuccess": MessageLookupByLibrary.simpleMessage(
            "Get the trade link successfully"),
        "giveUp": MessageLookupByLibrary.simpleMessage("Give up"),
        "gladToServe":
            MessageLookupByLibrary.simpleMessage("Glad to serve you"),
        "goApp": MessageLookupByLibrary.simpleMessage("Go to APP"),
        "goAppContinuePay": MessageLookupByLibrary.simpleMessage(
            "Please go to the App to continue to pay"),
        "goAppVerifySteamCookie": MessageLookupByLibrary.simpleMessage(
            "You need to verify your bound Steam account. Please log in to the App to complete the verification"),
        "goLogin": MessageLookupByLibrary.simpleMessage("Go to login"),
        "goMeeting": MessageLookupByLibrary.simpleMessage("Go to the venue"),
        "goRecharge": MessageLookupByLibrary.simpleMessage("Go to top up"),
        "goSteam":
            MessageLookupByLibrary.simpleMessage("Check the Steam Market"),
        "goToGet": MessageLookupByLibrary.simpleMessage("Go to get"),
        "goToInventory":
            MessageLookupByLibrary.simpleMessage("Go to inventory."),
        "goToLineFeedBack": MessageLookupByLibrary.simpleMessage(
            "Click to go to line to contact customer service"),
        "goToLook": MessageLookupByLibrary.simpleMessage("Go to look"),
        "goToPublic": MessageLookupByLibrary.simpleMessage("To the public"),
        "goToSet": MessageLookupByLibrary.simpleMessage("Go to set"),
        "goodsCDing":
            MessageLookupByLibrary.simpleMessage("The items is cooling"),
        "goodsChangePrice":
            MessageLookupByLibrary.simpleMessage("Items to change price"),
        "goodsDetail": MessageLookupByLibrary.simpleMessage("Items details"),
        "goodsHadSellDetailTips": MessageLookupByLibrary.simpleMessage(
            "The current product has been bought by others. Next time, remember to act quickly~"),
        "goodsMsg": MessageLookupByLibrary.simpleMessage("Item info"),
        "goodsSelling":
            MessageLookupByLibrary.simpleMessage("This item is on the shelf"),
        "goodsToTheShelves":
            MessageLookupByLibrary.simpleMessage("Items on sale"),
        "goodsUnableToTrade": MessageLookupByLibrary.simpleMessage(
            "This item can no longer be traded"),
        "goodsUnavailable":
            MessageLookupByLibrary.simpleMessage("This item cannot be traded"),
        "guideAnalyzing3DTips": MessageLookupByLibrary.simpleMessage(
            "Click here to start parsing 3D"),
        "guideOpenNoticeByReject": MessageLookupByLibrary.simpleMessage(
            "In order to notify you of the transaction message in a more timely manner, please go to the system settings to allow notification"),
        "guideViewDetailsAnalyzing2DTips": MessageLookupByLibrary.simpleMessage(
            "Click the image to view 2D analysis"),
        "guideViewDetailsAnalyzing3DTips":
            MessageLookupByLibrary.simpleMessage("Click here for 3D parsing"),
        "hadFollow": MessageLookupByLibrary.simpleMessage("Followed"),
        "hadInvalid": MessageLookupByLibrary.simpleMessage("No longer valid"),
        "hadWantingNoNewWanting": MessageLookupByLibrary.simpleMessage(
            "The current item purchase order is in progress and cannot be terminated. Please hold off until the order is completed."),
        "handleNow": MessageLookupByLibrary.simpleMessage("Do It Now"),
        "haveExpired": MessageLookupByLibrary.simpleMessage("Expired"),
        "havingDownload": MessageLookupByLibrary.simpleMessage("Downloaded"),
        "help": MessageLookupByLibrary.simpleMessage("Help"),
        "hintTextInputClassName": MessageLookupByLibrary.simpleMessage(
            "Please type in category name"),
        "hintTextInputItemName":
            MessageLookupByLibrary.simpleMessage("Please type in item name"),
        "hintTextInputMaxPrice":
            MessageLookupByLibrary.simpleMessage("The max price"),
        "hintTextInputMinPrice":
            MessageLookupByLibrary.simpleMessage("The min price"),
        "hintTextInputPrice":
            MessageLookupByLibrary.simpleMessage("Please input price"),
        "hintTextInputTemplateNumber": MessageLookupByLibrary.simpleMessage(
            "Please enter the number 0-1000"),
        "hintsSearchAccessory":
            MessageLookupByLibrary.simpleMessage("Please enter items name"),
        "hotProduct": MessageLookupByLibrary.simpleMessage("Hot"),
        "hotRecommend": MessageLookupByLibrary.simpleMessage("Hot recommend"),
        "hotRecommendTitle":
            MessageLookupByLibrary.simpleMessage("Find the hot items"),
        "hotSales": MessageLookupByLibrary.simpleMessage("Hot sales"),
        "hour": MessageLookupByLibrary.simpleMessage("Hour"),
        "iSee": MessageLookupByLibrary.simpleMessage("I see"),
        "idleLoadingText":
            MessageLookupByLibrary.simpleMessage("Pull up load more"),
        "idleRefreshText":
            MessageLookupByLibrary.simpleMessage("Pull down refresh"),
        "ignore": MessageLookupByLibrary.simpleMessage("Ignore"),
        "imageLoadingFailed":
            MessageLookupByLibrary.simpleMessage("Image loading failed..."),
        "immediatelyReceive":
            MessageLookupByLibrary.simpleMessage("Immediately receive it."),
        "immediatelySendOffer":
            MessageLookupByLibrary.simpleMessage("Send the offer immediately"),
        "include": MessageLookupByLibrary.simpleMessage("Include"),
        "includeNonWithdrawalBalance": MessageLookupByLibrary.simpleMessage(
            "Include non-withdrawal balance"),
        "increaseRange": MessageLookupByLibrary.simpleMessage("Increase range"),
        "inputCodeVerification": MessageLookupByLibrary.simpleMessage(
            "Please type in verification code"),
        "inputPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Please type in your phone number"),
        "introduce": MessageLookupByLibrary.simpleMessage("Introduce"),
        "invalidGoods": MessageLookupByLibrary.simpleMessage("Invalid items"),
        "invalidWant":
            MessageLookupByLibrary.simpleMessage("Invalid purchase order"),
        "inventoryClose":
            MessageLookupByLibrary.simpleMessage("Inventory not disclosed"),
        "inventoryDisclosureSteam":
            MessageLookupByLibrary.simpleMessage("Steam Inventory visible"),
        "inventoryFull": MessageLookupByLibrary.simpleMessage(
            "Upper limit of the inventory"),
        "inventoryInvisible":
            MessageLookupByLibrary.simpleMessage("Inventory invisible"),
        "inventoryNotDisclosedManualSetting":
            MessageLookupByLibrary.simpleMessage(
                "Inventory is not public, please set manually"),
        "inventoryOpen": MessageLookupByLibrary.simpleMessage(
            "Inventory has been published"),
        "inviteCode": MessageLookupByLibrary.simpleMessage("Invite code"),
        "iwantMoreThink":
            MessageLookupByLibrary.simpleMessage("I\'ll think about it again"),
        "joinedSteam": MessageLookupByLibrary.simpleMessage("Join Steam"),
        "lackBuyerAndSellerTime": MessageLookupByLibrary.simpleMessage(
            "Lack of buyer and seller time"),
        "languageChangeDesc": m13,
        "languageChangeTitle":
            MessageLookupByLibrary.simpleMessage("Switch language"),
        "languageChineseSimplified":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageChineseSimplifiedDesc":
            MessageLookupByLibrary.simpleMessage("Chinese, Simplified"),
        "languageCurrent": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglishDesc": MessageLookupByLibrary.simpleMessage("English"),
        "languageThai": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageThaiDesc": MessageLookupByLibrary.simpleMessage("Thai"),
        "leftTimeToPay":
            MessageLookupByLibrary.simpleMessage("Remaining time of payment"),
        "loadErrorClickRetry": MessageLookupByLibrary.simpleMessage(
            "Load error, click to try again"),
        "loadErrorTryAgainLater": MessageLookupByLibrary.simpleMessage(
            "The request failed. Please try again later"),
        "loadFailedText": MessageLookupByLibrary.simpleMessage("Load failed"),
        "loadingText": MessageLookupByLibrary.simpleMessage("Loading…"),
        "loadingWaitMoment":
            MessageLookupByLibrary.simpleMessage("Loading, please wait."),
        "logOut": MessageLookupByLibrary.simpleMessage("Logout"),
        "logOutError": MessageLookupByLibrary.simpleMessage("Logout failure"),
        "loginAtOnce": MessageLookupByLibrary.simpleMessage("Login now"),
        "loginBySteam":
            MessageLookupByLibrary.simpleMessage("Sign in by Steam"),
        "loginFailureReminder": MessageLookupByLibrary.simpleMessage(
            "Session expired,please login again"),
        "loginIntroduce":
            MessageLookupByLibrary.simpleMessage("Use CS2GO update your skin"),
        "loginLookMoreRemind":
            MessageLookupByLibrary.simpleMessage("Login to CS2GO to see more"),
        "loginOrRegister":
            MessageLookupByLibrary.simpleMessage("SIGN IN / SING UP"),
        "look3d": MessageLookupByLibrary.simpleMessage("3D view"),
        "look3dInfo": MessageLookupByLibrary.simpleMessage(
            "View item\'s 3D model directly in the browser"),
        "lookAll": MessageLookupByLibrary.simpleMessage("View All"),
        "lookHelps": MessageLookupByLibrary.simpleMessage("Go to the Helps"),
        "lookMore": MessageLookupByLibrary.simpleMessage("View more"),
        "lookOrder": MessageLookupByLibrary.simpleMessage("To check the order"),
        "lookWant":
            MessageLookupByLibrary.simpleMessage("Check purchase order"),
        "lowPrice": MessageLookupByLibrary.simpleMessage("Lowest price"),
        "lowPriceInfo": MessageLookupByLibrary.simpleMessage(
            "CS2GO provide the lowest price"),
        "lowestPrice":
            MessageLookupByLibrary.simpleMessage("Ultra low price pricing"),
        "makeSteamInventoryVisible": MessageLookupByLibrary.simpleMessage(
            "Make the Steam inventory visible"),
        "marketItemNotExist":
            MessageLookupByLibrary.simpleMessage("Items sold"),
        "mattersNeedAttention":
            MessageLookupByLibrary.simpleMessage("Matters need attention"),
        "maxPrice": MessageLookupByLibrary.simpleMessage("The max price"),
        "maxPriceDifference":
            MessageLookupByLibrary.simpleMessage("Differential list"),
        "maxWantPrice": MessageLookupByLibrary.simpleMessage(
            "The max purchase order price"),
        "maxWithdraw": MessageLookupByLibrary.simpleMessage("Maximum withdraw"),
        "maximumDiscount":
            MessageLookupByLibrary.simpleMessage("Maximum discount"),
        "merge": MessageLookupByLibrary.simpleMessage("Merge"),
        "message": MessageLookupByLibrary.simpleMessage("Message"),
        "minPrice": MessageLookupByLibrary.simpleMessage("The min price"),
        "minSellPrice":
            MessageLookupByLibrary.simpleMessage("The min sell price"),
        "mineMenuItemTitleBuyOrder":
            MessageLookupByLibrary.simpleMessage("Buy orders"),
        "mineMenuItemTitleCollectClass":
            MessageLookupByLibrary.simpleMessage("Followed class"),
        "mineMenuItemTitleCollectItem":
            MessageLookupByLibrary.simpleMessage("Followed item"),
        "mineMenuItemTitleHelpCenter":
            MessageLookupByLibrary.simpleMessage("Help center"),
        "mineMenuItemTitleMerchantSet":
            MessageLookupByLibrary.simpleMessage("Merchant Center"),
        "mineMenuItemTitleMyCollect":
            MessageLookupByLibrary.simpleMessage("Collection"),
        "mineMenuItemTitleMyWant":
            MessageLookupByLibrary.simpleMessage("My purchasing"),
        "mineMenuItemTitleSellingManage":
            MessageLookupByLibrary.simpleMessage("Selling items"),
        "mineMenuItemTitleSellingOrder":
            MessageLookupByLibrary.simpleMessage("Selling order"),
        "mineMenuItemTitleShopSet":
            MessageLookupByLibrary.simpleMessage("Shop settings"),
        "mineMenuItemTitleSteamSet":
            MessageLookupByLibrary.simpleMessage("Steam settings"),
        "mineMenuItemTitleWaitReceive":
            MessageLookupByLibrary.simpleMessage("Wait for receive"),
        "mineMenuItemTitleWaitSend":
            MessageLookupByLibrary.simpleMessage("Wait for sending"),
        "mineMenuItemTitleWallet":
            MessageLookupByLibrary.simpleMessage("Wallet"),
        "mineMenuSectionTitleMyBuy":
            MessageLookupByLibrary.simpleMessage("Orders"),
        "mineMenuSectionTitleMySell":
            MessageLookupByLibrary.simpleMessage("My sales"),
        "modify": MessageLookupByLibrary.simpleMessage("Modify"),
        "modifyPriceConfirm":
            MessageLookupByLibrary.simpleMessage("Modify price confirm"),
        "modifyPriceFail":
            MessageLookupByLibrary.simpleMessage("Failure to modify price"),
        "monetaryUnit": MessageLookupByLibrary.simpleMessage("Baht"),
        "more": MessageLookupByLibrary.simpleMessage("More"),
        "moreInformation": m14,
        "musicBoxSpecialArea":
            MessageLookupByLibrary.simpleMessage("Music kit area"),
        "musicBoxSpecialAreaIntro": MessageLookupByLibrary.simpleMessage(
            "The music kit will replace all the music in the game and can be analyzed with all the players who play with you. Music kits are divided into ordinary music kits and StatTrak™ Music kits, both are the same style. The difference is StatTrak ™ \'s music kit has ™ Technology, which can track several statistics when the owner equips. This item records the number of official competitive MVPs."),
        "musicKitAudition":
            MessageLookupByLibrary.simpleMessage("Music kit audition"),
        "myFavorite": MessageLookupByLibrary.simpleMessage("My favorite"),
        "myInventory": MessageLookupByLibrary.simpleMessage("My inventory"),
        "nameTags": MessageLookupByLibrary.simpleMessage("Name tags"),
        "needBuyOrderHandle": MessageLookupByLibrary.simpleMessage(
            "The items you buy,  need to handle the offer."),
        "needGuardConfirmDesc": MessageLookupByLibrary.simpleMessage(
            "You have a transaction need Guard confirmation"),
        "needSellOrderHandle": MessageLookupByLibrary.simpleMessage(
            "The items you sell, need to handle the offer."),
        "needVerify":
            MessageLookupByLibrary.simpleMessage("Steam login invalid"),
        "needVerifyYourSteamAccount": MessageLookupByLibrary.simpleMessage(
            "Your Steam login is invalid, please log in again"),
        "networkError": MessageLookupByLibrary.simpleMessage("Network error"),
        "newEditionUpdateText":
            MessageLookupByLibrary.simpleMessage("New version and update"),
        "newVersion":
            MessageLookupByLibrary.simpleMessage("New version available"),
        "nextStep": MessageLookupByLibrary.simpleMessage("Next step"),
        "nickName": MessageLookupByLibrary.simpleMessage("Nick name"),
        "noCollectClass": MessageLookupByLibrary.simpleMessage("No collection"),
        "noCollectItem":
            MessageLookupByLibrary.simpleMessage("No followed items"),
        "noData": MessageLookupByLibrary.simpleMessage("No data"),
        "noFeeInPromotionPeriod": MessageLookupByLibrary.simpleMessage(
            "(During the event, the handling fee will be waived)"),
        "noLimitHero": MessageLookupByLibrary.simpleMessage("Unlimited heroes"),
        "noMoreText": MessageLookupByLibrary.simpleMessage("No more data"),
        "noNext": MessageLookupByLibrary.simpleMessage("Don\'t prompt again"),
        "noneTransaction":
            MessageLookupByLibrary.simpleMessage("Can\'t be traded"),
        "normalSellPrice":
            MessageLookupByLibrary.simpleMessage("Normal selling price"),
        "normalTransaction":
            MessageLookupByLibrary.simpleMessage("Normal trading"),
        "noticeSystem":
            MessageLookupByLibrary.simpleMessage("System notification"),
        "noticeTransaction":
            MessageLookupByLibrary.simpleMessage("Transaction notification"),
        "notification": MessageLookupByLibrary.simpleMessage("Notice"),
        "number": MessageLookupByLibrary.simpleMessage("Number"),
        "obtain": MessageLookupByLibrary.simpleMessage("Obtain"),
        "offLine": MessageLookupByLibrary.simpleMessage("Offline"),
        "officialCustomerService":
            MessageLookupByLibrary.simpleMessage("Official customer service"),
        "oldVersion": MessageLookupByLibrary.simpleMessage("No new version"),
        "onLine": MessageLookupByLibrary.simpleMessage("Online"),
        "onSellFail": MessageLookupByLibrary.simpleMessage("On sell failed"),
        "onSelling": MessageLookupByLibrary.simpleMessage("On sell"),
        "oneKeyFixPrice":
            MessageLookupByLibrary.simpleMessage("One key to fix the price"),
        "oneKeySet": MessageLookupByLibrary.simpleMessage("One key set"),
        "onlineCustomerService":
            MessageLookupByLibrary.simpleMessage("Online service"),
        "open": MessageLookupByLibrary.simpleMessage("Open"),
        "openDate": MessageLookupByLibrary.simpleMessage("Unlock date"),
        "openInventoryVisibleFail": MessageLookupByLibrary.simpleMessage(
            "Failed to set inventory visible"),
        "openInventoryVisibleSuccess": MessageLookupByLibrary.simpleMessage(
            "Set inventory visible successfully"),
        "openShopAfterUpdate": MessageLookupByLibrary.simpleMessage(
            "Open the store after updating."),
        "openShopNeeds":
            MessageLookupByLibrary.simpleMessage("Opening a store needs"),
        "operation": MessageLookupByLibrary.simpleMessage("Operation"),
        "operationFailPleaseRecharge": MessageLookupByLibrary.simpleMessage(
            "Operation failed, the account balance is insufficient, please go to top up."),
        "orderBuyLog": MessageLookupByLibrary.simpleMessage("Buy list"),
        "orderDetail": MessageLookupByLibrary.simpleMessage("Order detail"),
        "orderExpiredOrFinished": MessageLookupByLibrary.simpleMessage(
            "The following offer has been completed or invalid"),
        "orderInformation":
            MessageLookupByLibrary.simpleMessage("Order detail"),
        "orderListNumber": MessageLookupByLibrary.simpleMessage("Order ID"),
        "orderNotExist":
            MessageLookupByLibrary.simpleMessage("Order does not exist"),
        "orderNumber": MessageLookupByLibrary.simpleMessage("Order number"),
        "orderTime": MessageLookupByLibrary.simpleMessage("Order time"),
        "orderType": MessageLookupByLibrary.simpleMessage("Order type"),
        "ordinary": MessageLookupByLibrary.simpleMessage("Ordinary"),
        "ornamentsCatalogue":
            MessageLookupByLibrary.simpleMessage("List of items"),
        "ornamentsTransaction":
            MessageLookupByLibrary.simpleMessage("Trade items"),
        "other": MessageLookupByLibrary.simpleMessage("Other"),
        "otherPartyJoinSteamTime":
            MessageLookupByLibrary.simpleMessage("Date of joining Steam:"),
        "outPrint": MessageLookupByLibrary.simpleMessage("Sold out"),
        "pageErrorRetryOrNot": MessageLookupByLibrary.simpleMessage(
            "Page loading error, try again?"),
        "pageInitError":
            MessageLookupByLibrary.simpleMessage("Page initialization error"),
        "paintSeed": MessageLookupByLibrary.simpleMessage("Skin plant"),
        "parsingOngoing": MessageLookupByLibrary.simpleMessage("Being parsed"),
        "parsingToPrepare": MessageLookupByLibrary.simpleMessage("Parsing"),
        "pay": MessageLookupByLibrary.simpleMessage("Pay"),
        "payFailedPleaseRetry": MessageLookupByLibrary.simpleMessage(
            "Payment failed, please try again"),
        "paySolution": MessageLookupByLibrary.simpleMessage("Pay Solution"),
        "paySucSendOfferNotice": MessageLookupByLibrary.simpleMessage(
            "Send an offer to the seller, and once the seller accepts the offer, the item goes directly to your Steam inventory, with no need to confirm it and retrieval."),
        "payTimeout":
            MessageLookupByLibrary.simpleMessage("The payment is out of time"),
        "payTips": MessageLookupByLibrary.simpleMessage("Tips for Payment"),
        "payType": MessageLookupByLibrary.simpleMessage("Payment methods"),
        "payment": MessageLookupByLibrary.simpleMessage("Make a payment"),
        "paymentSuccessful":
            MessageLookupByLibrary.simpleMessage("Payment Successful"),
        "personName": MessageLookupByLibrary.simpleMessage("Name"),
        "personalCenter":
            MessageLookupByLibrary.simpleMessage("Personal center"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone number"),
        "piece": MessageLookupByLibrary.simpleMessage("Piece"),
        "pieceNumber": MessageLookupByLibrary.simpleMessage("Total count"),
        "placeholderErrorBtn": MessageLookupByLibrary.simpleMessage("Reload"),
        "placeholderErrorMsg":
            MessageLookupByLibrary.simpleMessage("No network, try refresh"),
        "placeholderInvalidDataMsg":
            MessageLookupByLibrary.simpleMessage("Invalid data"),
        "placeholderNoDataMsg": MessageLookupByLibrary.simpleMessage("No data"),
        "placeholderNoNoticeMsg":
            MessageLookupByLibrary.simpleMessage("No notices"),
        "pleaseAdd": MessageLookupByLibrary.simpleMessage("Please add"),
        "pleaseBindOwnerBankCard": MessageLookupByLibrary.simpleMessage(
            "Please bind the card holder\'s bank card"),
        "pleaseCheckOrderStatus": MessageLookupByLibrary.simpleMessage(
            "No operation is required for this order. Please confirm the status"),
        "pleaseConfirmAllPrice":
            MessageLookupByLibrary.simpleMessage("Please confirm all prices"),
        "pleaseConfirmToken": MessageLookupByLibrary.simpleMessage(
            "Please go to the Steam Token  to confirm."),
        "pleaseDownloadAppToRevealOrders": MessageLookupByLibrary.simpleMessage(
            "You need to receive items within a limited time. Please download the APP to check the order status immediately"),
        "pleaseEnterTheCorrectInvitationCode":
            MessageLookupByLibrary.simpleMessage(
                "Please enter the correct invitation code"),
        "pleaseExchangeCode": MessageLookupByLibrary.simpleMessage(
            "Please enter the redeem code"),
        "pleaseFillNextInfoBeforeSell": MessageLookupByLibrary.simpleMessage(
            "Please complete the following information before sell"),
        "pleaseFillSteamBeforeOperation": MessageLookupByLibrary.simpleMessage(
            "Please complete the Steam information before you start"),
        "pleaseFillYourInfos": MessageLookupByLibrary.simpleMessage(
            "Please fill in your information"),
        "pleaseFindReasonInOrderList": MessageLookupByLibrary.simpleMessage(
            "Please go to the buy list to check the reason of order failure, and the payment amount will be returned in the original way."),
        "pleaseFinishSetBeforeTransaction":
            MessageLookupByLibrary.simpleMessage(
                "Please complete the following Settings before trading"),
        "pleaseGoSteamConfirmBuyersJoinTime": MessageLookupByLibrary.simpleMessage(
            "Please go to Steam APP to confirm this offer and carefully check the buyer\'s Steam registration time"),
        "pleaseGotoWalletCheck": MessageLookupByLibrary.simpleMessage(
            "Please go to My Wallet to check"),
        "pleaseInputApiKey":
            MessageLookupByLibrary.simpleMessage("Please enter the API key"),
        "pleaseInputBankCardNumberWithLength": m15,
        "pleaseInputPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Please enter your phone number"),
        "pleaseInputRealCodeVerification": MessageLookupByLibrary.simpleMessage(
            "Please type in correct verification code"),
        "pleaseInputRealPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Please type in correct phone number"),
        "pleaseInputURTradeUrl": MessageLookupByLibrary.simpleMessage(
            "Please enter the transaction URL"),
        "pleaseInputVerificationCode": MessageLookupByLibrary.simpleMessage(
            "Please enter the verification code"),
        "pleaseInputWithdrawAmount": MessageLookupByLibrary.simpleMessage(
            "Please enter the withdrawal amount"),
        "pleaseInputYour": m16,
        "pleaseLogin": MessageLookupByLibrary.simpleMessage("Please login"),
        "pleaseManualSettingAPIKey": MessageLookupByLibrary.simpleMessage(
            "The API KEY is not set. Set it manually"),
        "pleaseOperationManual":
            MessageLookupByLibrary.simpleMessage("Please set it manually."),
        "pleaseReTryBuy":
            MessageLookupByLibrary.simpleMessage("Please buy again."),
        "pleaseResponseTradeOfferInApp": MessageLookupByLibrary.simpleMessage(
            "Please go to the app to respond to the offer"),
        "pleaseRetry": MessageLookupByLibrary.simpleMessage("Please retry"),
        "pleaseSelectBankAgent":
            MessageLookupByLibrary.simpleMessage("Please select bank agent"),
        "pleaseSendTradeOfferInApp": MessageLookupByLibrary.simpleMessage(
            "Please send trade offer in APP"),
        "pleaseWaitForComing":
            MessageLookupByLibrary.simpleMessage("Please wait for coming"),
        "pleaseWaitOfferCheck": MessageLookupByLibrary.simpleMessage(
            "The trade offer is being checked, please wait"),
        "preIncome":
            MessageLookupByLibrary.simpleMessage("Preliminary earnings"),
        "price": MessageLookupByLibrary.simpleMessage("Price"),
        "priceModified": MessageLookupByLibrary.simpleMessage("Price modified"),
        "privacyAgreement":
            MessageLookupByLibrary.simpleMessage("Privacy agreement"),
        "processing": MessageLookupByLibrary.simpleMessage("Processing"),
        "promptPayTip": MessageLookupByLibrary.simpleMessage(
            "(Please take a screenshot for paying. The validity period is 15 minutes.)"),
        "propertyDescription":
            MessageLookupByLibrary.simpleMessage("Property description"),
        "published": MessageLookupByLibrary.simpleMessage("Published"),
        "purchaseDetails":
            MessageLookupByLibrary.simpleMessage("Purchase details"),
        "purchaser": m17,
        "querying": MessageLookupByLibrary.simpleMessage("Querying"),
        "quickSellProcess":
            MessageLookupByLibrary.simpleMessage("Quick selling process"),
        "quickSellProcessInfoFirst": MessageLookupByLibrary.simpleMessage(
            "1. Buyers publish purchase information;"),
        "quickSellProcessInfoFourth": MessageLookupByLibrary.simpleMessage(
            "4. The buyer responds to the transaction offer, the items arrive at the buyer\'s inventory, CS2GO makes payment to the seller, and the transaction is completed."),
        "quickSellProcessInfoSecond": MessageLookupByLibrary.simpleMessage(
            "2. CS2GO freezes the balance of the buyer\'s purchase value"),
        "quickSellProcessInfoThird": MessageLookupByLibrary.simpleMessage(
            "3. The seller sends the Steam trade offer to the buyer in CS2GO APP;"),
        "quotationAssistant":
            MessageLookupByLibrary.simpleMessage("Offer assistant"),
        "quotationAssistantRemindMsg": MessageLookupByLibrary.simpleMessage(
            "Please check the Steam information for delivery and receipt!!"),
        "rankingDecrease": MessageLookupByLibrary.simpleMessage("Decline list"),
        "rankingIncrease":
            MessageLookupByLibrary.simpleMessage("Increase list"),
        "rankingSteamDiscount":
            MessageLookupByLibrary.simpleMessage("Steam Discount List"),
        "realIncome": MessageLookupByLibrary.simpleMessage("Real income"),
        "receiveGoodsNoConfirmSteamJoinTime":
            MessageLookupByLibrary.simpleMessage(
                "No need to confirm the registration date when receiving items"),
        "receiveGoodsOrder":
            MessageLookupByLibrary.simpleMessage("Receipt order"),
        "recentOrderNumbers": m18,
        "recentOrders":
            MessageLookupByLibrary.simpleMessage("The recent order"),
        "recently": MessageLookupByLibrary.simpleMessage("Recently"),
        "recentlySevenDays":
            MessageLookupByLibrary.simpleMessage("recent 7 days"),
        "recentlySixtyDays":
            MessageLookupByLibrary.simpleMessage("recent 60 days"),
        "recentlyThirtyDays":
            MessageLookupByLibrary.simpleMessage("recent 30 days"),
        "rechargeLog": MessageLookupByLibrary.simpleMessage("Recharge history"),
        "rechargeNote": MessageLookupByLibrary.simpleMessage("Top up notice"),
        "rechargeNote1": MessageLookupByLibrary.simpleMessage(
            "1. The top up balance is non-cash balance, which can only be used for items purchase and purchase, not cash withdrawal."),
        "rechargeNote1Us": MessageLookupByLibrary.simpleMessage(
            "1. No charge from CS2GO for each recharge"),
        "rechargeNote2": m19,
        "rechargeNote2Us": m20,
        "rechargeNote3": MessageLookupByLibrary.simpleMessage(
            "3.A refund service charge of 1% of the recharge amount will be charged for the refund."),
        "rechargeNote3Us": MessageLookupByLibrary.simpleMessage(
            "3. The balance cannot be withdrawn"),
        "rechargeNote4": MessageLookupByLibrary.simpleMessage(
            "4. Please contact customer service in case of any problem in recharging"),
        "recommendPrice":
            MessageLookupByLibrary.simpleMessage("Recommended pricing"),
        "recommendSection":
            MessageLookupByLibrary.simpleMessage("Recommend section"),
        "recommendSectionTitle": MessageLookupByLibrary.simpleMessage(
            "The most professional CSGO item set"),
        "reconfirm": MessageLookupByLibrary.simpleMessage("Reconfirm"),
        "recordExchange": MessageLookupByLibrary.simpleMessage("Redeem record"),
        "redeemCode": MessageLookupByLibrary.simpleMessage("Redeem Code"),
        "referencePrice":
            MessageLookupByLibrary.simpleMessage("Suggested price"),
        "referencePrices":
            MessageLookupByLibrary.simpleMessage("Suggested price"),
        "refresh": MessageLookupByLibrary.simpleMessage("Refresh"),
        "refreshCompleteText":
            MessageLookupByLibrary.simpleMessage("Refresh completed"),
        "refreshFailedText":
            MessageLookupByLibrary.simpleMessage("Refresh failed"),
        "refreshingText": MessageLookupByLibrary.simpleMessage("Refreshing…"),
        "refund": MessageLookupByLibrary.simpleMessage("Refund"),
        "registrationTimeSteam":
            MessageLookupByLibrary.simpleMessage("Steam Registration Time:"),
        "releaseWantSuc": MessageLookupByLibrary.simpleMessage(
            "Release for purchase successful"),
        "reminderDelay": MessageLookupByLibrary.simpleMessage(
            "Status will update in several minutes"),
        "replaceBindPhoneDescribe": MessageLookupByLibrary.simpleMessage(
            "Please verify the phone number which you want to change."),
        "requestCancelled":
            MessageLookupByLibrary.simpleMessage("Request cancelled"),
        "resendCode": MessageLookupByLibrary.simpleMessage("Resend"),
        "reset": MessageLookupByLibrary.simpleMessage("Reset"),
        "responseOffer": MessageLookupByLibrary.simpleMessage("Response Offer"),
        "revealOrders": MessageLookupByLibrary.simpleMessage("Open Order"),
        "rushPurchase": MessageLookupByLibrary.simpleMessage("Rush to buy"),
        "salesStatisticsInTheLastSevenDays":
            MessageLookupByLibrary.simpleMessage(
                "Sales statistics in the last 7 days"),
        "save": MessageLookupByLibrary.simpleMessage("Save"),
        "saveFailed": MessageLookupByLibrary.simpleMessage("Not saved"),
        "saveSuccess": MessageLookupByLibrary.simpleMessage("Saved"),
        "scanQRCodeToPay": MessageLookupByLibrary.simpleMessage(
            "Mobile phone scanning QR code payment"),
        "screenBtn": MessageLookupByLibrary.simpleMessage("Screen"),
        "searchHistory": MessageLookupByLibrary.simpleMessage("Search history"),
        "secondKillVenue":
            MessageLookupByLibrary.simpleMessage("Seckill venue"),
        "selectDownTheShelvesGoods": MessageLookupByLibrary.simpleMessage(
            "Please select the items you want to off sale"),
        "selectGoodsToSell": MessageLookupByLibrary.simpleMessage(
            "Please select the items you want to stock"),
        "selectNeedChangePriceGoods": MessageLookupByLibrary.simpleMessage(
            "Please select the item whose price you want to modify the price."),
        "selectSupplyGoods": MessageLookupByLibrary.simpleMessage(
            "Please select the items to be supplied"),
        "selectionCleaned": MessageLookupByLibrary.simpleMessage(
            "The selected items have been cleared"),
        "sellCountLimited": MessageLookupByLibrary.simpleMessage(
            "The quantity limit on sale has been exceeded"),
        "sellEarningsTips": m21,
        "sellError": MessageLookupByLibrary.simpleMessage("Sell failure"),
        "sellGoodsOrder":
            MessageLookupByLibrary.simpleMessage("Shipping Order"),
        "sellOrder": MessageLookupByLibrary.simpleMessage("Sell order"),
        "sellSuc": MessageLookupByLibrary.simpleMessage("Sell successfully"),
        "seller": MessageLookupByLibrary.simpleMessage("Seller"),
        "sellerAccountError":
            MessageLookupByLibrary.simpleMessage("Seller account is abnormal"),
        "sellerCancelOrder":
            MessageLookupByLibrary.simpleMessage("Seller cancels order"),
        "sellerCancelTrade":
            MessageLookupByLibrary.simpleMessage("Seller cancels the offer"),
        "sellerConfirm":
            MessageLookupByLibrary.simpleMessage("Seller confirmation"),
        "sellerJoinSteam":
            MessageLookupByLibrary.simpleMessage("Seller join Steam："),
        "sellerMsg":
            MessageLookupByLibrary.simpleMessage("The seller information"),
        "sellerShipTimeout":
            MessageLookupByLibrary.simpleMessage("Seller delivery timeout"),
        "sellerTradeoffer":
            MessageLookupByLibrary.simpleMessage("Seller\'s offer"),
        "selling": MessageLookupByLibrary.simpleMessage("On sale"),
        "sellingGoods": MessageLookupByLibrary.simpleMessage("Selling"),
        "sellingThird": MessageLookupByLibrary.simpleMessage("On sale"),
        "sendEmail": MessageLookupByLibrary.simpleMessage("Send mail"),
        "sendError": MessageLookupByLibrary.simpleMessage("Delivery failure"),
        "sendOffer": MessageLookupByLibrary.simpleMessage("Send offer"),
        "sendOfferSuc": MessageLookupByLibrary.simpleMessage("Offer sent"),
        "sendOfferSucNotice": MessageLookupByLibrary.simpleMessage(
            "Please wait for the seller\'s response to the offer, and there is no need to confirm it later."),
        "sendSucAndThirtyMinutesToConfirm": MessageLookupByLibrary.simpleMessage(
            "Offer sent successfully, you need to go to the Steam token within 30 minutes to confirm, otherwise your supply rights will be cancelled."),
        "sendTradeFrequentlyPleaseTryAgainLater":
            MessageLookupByLibrary.simpleMessage(
                "Sending trade offers too often or too many pending trade offers, please try again later."),
        "sendTradeOffer":
            MessageLookupByLibrary.simpleMessage("Send the trade offer"),
        "sendTradeOfferFailedRetryOrNot": MessageLookupByLibrary.simpleMessage(
            "Failed to send the trade offer, try it again?"),
        "sendTradeOfferTimeout": MessageLookupByLibrary.simpleMessage(
            "Time out for sending trade offer"),
        "sendTradeSuccess": MessageLookupByLibrary.simpleMessage(
            "Sent trade offer successfully"),
        "sendingTrade":
            MessageLookupByLibrary.simpleMessage("sending trade offer"),
        "serverNoResponse":
            MessageLookupByLibrary.simpleMessage("Server no response"),
        "serviceCharge": MessageLookupByLibrary.simpleMessage("Service charge"),
        "serviceFee": MessageLookupByLibrary.simpleMessage("Service fee"),
        "setPrice": MessageLookupByLibrary.simpleMessage("Set Price"),
        "setting": MessageLookupByLibrary.simpleMessage("Setting"),
        "settingAbout": MessageLookupByLibrary.simpleMessage("About"),
        "settingAccount":
            MessageLookupByLibrary.simpleMessage("Account Setting"),
        "settingLanguage": MessageLookupByLibrary.simpleMessage("Language"),
        "settingNow": MessageLookupByLibrary.simpleMessage("Set Now"),
        "settingPublic": MessageLookupByLibrary.simpleMessage("Setting public"),
        "settingPush":
            MessageLookupByLibrary.simpleMessage("Push notification"),
        "sevenSendSucRate": MessageLookupByLibrary.simpleMessage(
            "7 days delivery success rate"),
        "sevenSendTime": MessageLookupByLibrary.simpleMessage(
            "7 days average delivery time"),
        "shareActiveLink":
            MessageLookupByLibrary.simpleMessage("Copy URL to paste board"),
        "shelvesActTasted":
            MessageLookupByLibrary.simpleMessage("Off sale items"),
        "shelvesTasted": MessageLookupByLibrary.simpleMessage("On sale items"),
        "shopForbidden": MessageLookupByLibrary.simpleMessage("Shop banned"),
        "shopForbiddenGoodsInvisibleAndCannotSell":
            MessageLookupByLibrary.simpleMessage(
                "The store has been closed, the items on sale will not be displayed, and new items cannot be put on sale."),
        "shopOffLineShowMsg": MessageLookupByLibrary.simpleMessage(
            "Your on sale items and purchasing orders will unavailable when your store is offline,but items paid will not affected"),
        "shopOffline": MessageLookupByLibrary.simpleMessage("Store offline"),
        "shopOfflineAreYouSureSell": MessageLookupByLibrary.simpleMessage(
            "The store is offline, and the items will not be displayed. Do you want to continue?"),
        "showWithdrawLog":
            MessageLookupByLibrary.simpleMessage("Check withdraw history"),
        "sizer": MessageLookupByLibrary.simpleMessage("Filter"),
        "skinNumber": MessageLookupByLibrary.simpleMessage("Skin number"),
        "skip": MessageLookupByLibrary.simpleMessage("Skip"),
        "skipSteamSetting":
            MessageLookupByLibrary.simpleMessage("Skip Steam Settings"),
        "slogan": MessageLookupByLibrary.simpleMessage(
            "CS2GO is a convenient and safe trading platform"),
        "slowerSellPrice":
            MessageLookupByLibrary.simpleMessage("Slow selling price"),
        "slowestSellPrice":
            MessageLookupByLibrary.simpleMessage("Very slow selling price"),
        "soldOut": MessageLookupByLibrary.simpleMessage("Sold"),
        "split": MessageLookupByLibrary.simpleMessage("Split"),
        "startLater": MessageLookupByLibrary.simpleMessage("Start after"),
        "steamAccountError": MessageLookupByLibrary.simpleMessage(
            "Steam accounts cannot be traded"),
        "steamAccountNotMatch": MessageLookupByLibrary.simpleMessage(
            "The Steam account does not match, please verify again."),
        "steamAccountNotTrade": MessageLookupByLibrary.simpleMessage(
            "Your Steam account cannot be traded."),
        "steamAccountNotTradeDesc": MessageLookupByLibrary.simpleMessage(
            "Your Steam account cannot be traded, click here for details."),
        "steamApiKeyError":
            MessageLookupByLibrary.simpleMessage("Steam API key fails"),
        "steamApiKeyErrorDescribe": MessageLookupByLibrary.simpleMessage(
            "Your API key is invalid. Please update the API key in time to avoid transaction failure."),
        "steamConfig": MessageLookupByLibrary.simpleMessage("Setting Steam"),
        "steamCookieExpiredError": MessageLookupByLibrary.simpleMessage(
            "Please login your Steam account."),
        "steamIncompleteInformation": MessageLookupByLibrary.simpleMessage(
            "Steam information is incomplete"),
        "steamInfoNoPublic": MessageLookupByLibrary.simpleMessage(
            "Steam information is unpublished."),
        "steamInfoNoPublicDescribe": MessageLookupByLibrary.simpleMessage(
            "Your Steam information is not public, please update the settings to avoid failed transactions."),
        "steamInventoryNotExists": MessageLookupByLibrary.simpleMessage(
            "Steam inventory do not exist"),
        "steamInventoryPrivate": MessageLookupByLibrary.simpleMessage(
            "Steam stock is not publicly available"),
        "steamMarket": MessageLookupByLibrary.simpleMessage("Steam market"),
        "steamOriginPrice":
            MessageLookupByLibrary.simpleMessage("Steam original price"),
        "steamPerfectInformation":
            MessageLookupByLibrary.simpleMessage("Complete Steam information"),
        "steamPrice": MessageLookupByLibrary.simpleMessage("Steam pricing"),
        "steamReferencePrice":
            MessageLookupByLibrary.simpleMessage("Steam suggested price"),
        "steamRegisterTimeUnavailable": MessageLookupByLibrary.simpleMessage(
            "Unable to get Steam registration time."),
        "steamTradeUrlError": MessageLookupByLibrary.simpleMessage(
            "The Steam transaction link is invalid"),
        "steamTradeUrlErrorDescribe": MessageLookupByLibrary.simpleMessage(
            "Your trading link is invalid, please update the trading link in time to avoid trading failure."),
        "steamUnableToTrade":
            MessageLookupByLibrary.simpleMessage("Steam unable to trade"),
        "steamUnableToTradeShowMsg": MessageLookupByLibrary.simpleMessage(
            "Steam cannot trade/no token is bound, unable to open the shop"),
        "step": MessageLookupByLibrary.simpleMessage("Step"),
        "step1Info": MessageLookupByLibrary.simpleMessage(
            "Add your Steam trade URL for sellers to ship to your inventory"),
        "step1Title": MessageLookupByLibrary.simpleMessage("Sign in by Steam"),
        "step2Info": MessageLookupByLibrary.simpleMessage(
            "Select your interested items at CS2GO"),
        "step2Title":
            MessageLookupByLibrary.simpleMessage("Evaluate and select items"),
        "step3Info": MessageLookupByLibrary.simpleMessage(
            "Pay for items through multiple ways"),
        "step4Info": MessageLookupByLibrary.simpleMessage(
            "Supplier will deliver item in 12 hours"),
        "step4Title":
            MessageLookupByLibrary.simpleMessage("Delivery by seller"),
        "stickerConfirmTips": MessageLookupByLibrary.simpleMessage(
            "The seller needs to ensure that the printing information of the items on sale is consistent with the inventory, and scraping the printing before shipment will lead to the account being banned"),
        "stickers": MessageLookupByLibrary.simpleMessage("Stickers"),
        "stickersAbrasion":
            MessageLookupByLibrary.simpleMessage("Stickers Exterior value"),
        "storeStatus": MessageLookupByLibrary.simpleMessage("Store status"),
        "submitFailedPleaseRetryOrContactCS":
            MessageLookupByLibrary.simpleMessage(
                "Submit failed, please retry or contact customer service."),
        "submittedAndWillTransferredAfterDays": m22,
        "success": MessageLookupByLibrary.simpleMessage("Succeed"),
        "successDownTheShelvesResultNumberNotice": m23,
        "successfulExchange":
            MessageLookupByLibrary.simpleMessage("Redemption succeeded"),
        "supplyAndSendOffer":
            MessageLookupByLibrary.simpleMessage("Supply, send offer"),
        "supplyError": MessageLookupByLibrary.simpleMessage("Supply failure"),
        "supplyOrder": MessageLookupByLibrary.simpleMessage("Supply order"),
        "supplySuc":
            MessageLookupByLibrary.simpleMessage("Supply successfully"),
        "supplyViolation":
            MessageLookupByLibrary.simpleMessage("Supply banned"),
        "sureLogOut": MessageLookupByLibrary.simpleMessage("Sure to log out?"),
        "tabBarItemDemo": MessageLookupByLibrary.simpleMessage("Component"),
        "tabBarItemHome": MessageLookupByLibrary.simpleMessage("Home"),
        "tabBarItemMarket": MessageLookupByLibrary.simpleMessage("Market"),
        "tabBarItemMine": MessageLookupByLibrary.simpleMessage("Mine"),
        "tabBarItemStock": MessageLookupByLibrary.simpleMessage("Inventory"),
        "takeOut": MessageLookupByLibrary.simpleMessage("Removing"),
        "takeOutSteam":
            MessageLookupByLibrary.simpleMessage("Take it out to Steam"),
        "takeOutTitle": MessageLookupByLibrary.simpleMessage(
            "The offer is being sent to your steam account. Please respond in time after sending."),
        "takeOutaccessories":
            MessageLookupByLibrary.simpleMessage("Take out the items"),
        "takenOut": MessageLookupByLibrary.simpleMessage("Removed"),
        "terminalWantFail": MessageLookupByLibrary.simpleMessage(
            "Failed to terminate the purchase"),
        "terminationWant":
            MessageLookupByLibrary.simpleMessage("Termination of purchase"),
        "testTwoParameters": m24,
        "thirtySendSucRate": MessageLookupByLibrary.simpleMessage(
            "30 days delivery success rate"),
        "thirtySendTime": MessageLookupByLibrary.simpleMessage(
            "30 days average delivery time"),
        "time": MessageLookupByLibrary.simpleMessage("Time"),
        "timeUnitHour": MessageLookupByLibrary.simpleMessage("Hour"),
        "timeUnitMinute": MessageLookupByLibrary.simpleMessage("Minute"),
        "timeUnitSecond": MessageLookupByLibrary.simpleMessage("Second"),
        "tips": MessageLookupByLibrary.simpleMessage("Tips"),
        "tipsUserBindTradeUrl": MessageLookupByLibrary.simpleMessage(
            "We need your Steam transaction link to send you the items you purchased"),
        "tipsZeroBuyActivityGiveUp": MessageLookupByLibrary.simpleMessage(
            "If you return, you will be deemed to have given up this \"0 yuan purchase\" activity."),
        "toSellOrderLookFailReason": MessageLookupByLibrary.simpleMessage(
            "Please go to the Sale Record to find out why the order failed."),
        "toSteamConfirm": MessageLookupByLibrary.simpleMessage(
            "Go to the Steam token to confirm"),
        "toTheShelves": MessageLookupByLibrary.simpleMessage("On sale"),
        "toTheShelvesConfirm":
            MessageLookupByLibrary.simpleMessage("On sale confirm"),
        "toTheShelvesResultNumberNotice": m25,
        "today": MessageLookupByLibrary.simpleMessage("Today"),
        "todayGoodPrice": MessageLookupByLibrary.simpleMessage("Lower price"),
        "tooManyWithdraw": MessageLookupByLibrary.simpleMessage(
            "The number of withdrawals that day has reached the maximum."),
        "tooMuchBuyOrderPleaseTryAgainLater":
            MessageLookupByLibrary.simpleMessage(
                "There are too many purchase orders. Please try again later."),
        "tooMuchOrderWaitingPay": MessageLookupByLibrary.simpleMessage(
            "There are too many pending purchase orders to initiate new purchase orders."),
        "tooMuchOrderWaitingSendTrade": MessageLookupByLibrary.simpleMessage(
            "There are too many currently waiting orders to initiate new purchase orders."),
        "totalGoodsNumber": m26,
        "totalPrice": MessageLookupByLibrary.simpleMessage("Amount"),
        "totalSell": MessageLookupByLibrary.simpleMessage("Total sell"),
        "totalToPay": MessageLookupByLibrary.simpleMessage("The total payment"),
        "tradeAfterFillSteamInfoInMyPageContinue":
            MessageLookupByLibrary.simpleMessage(
                "Improve Steam information as a prerequisite for trading, which can be continued at the bottom of the \"My\" page"),
        "tradeEnd": MessageLookupByLibrary.simpleMessage("Trade end"),
        "tradeError": MessageLookupByLibrary.simpleMessage("Trade error"),
        "tradeLinkApiKeyFail": MessageLookupByLibrary.simpleMessage(
            "Failed to get the transaction link/API KEy."),
        "tradeLinkApiKeySuccess": MessageLookupByLibrary.simpleMessage(
            "The transaction link/API KEy was got successfully."),
        "tradeNoticePush":
            MessageLookupByLibrary.simpleMessage("Transaction message push"),
        "tradeOfferCenterAutoOpenTip": MessageLookupByLibrary.simpleMessage(
            "The offer center will pop up automatically when the current offer to be shipped or received"),
        "tradeOfferCenterTip1": MessageLookupByLibrary.simpleMessage(
            "1. Please check the steam registration date when confirming the token."),
        "tradeOfferCenterTip2": MessageLookupByLibrary.simpleMessage(
            "2. There will be a delay in the offer test. Please wait patiently after the processing is completed"),
        "tradeOfferHandle":
            MessageLookupByLibrary.simpleMessage("Offer processing"),
        "tradeOfferHandledPleaseWaitUpdate":
            MessageLookupByLibrary.simpleMessage(
                "Offer has been processed, please wait for status update"),
        "tradeOfferWaitSend":
            MessageLookupByLibrary.simpleMessage("trade offer wait to send"),
        "tradeOfferWaitSendDescribe": MessageLookupByLibrary.simpleMessage(
            "There is a trade offer wait to send, do you want to send it?"),
        "tradeOffersProcessing":
            MessageLookupByLibrary.simpleMessage("Processing offer"),
        "tradeSuc": MessageLookupByLibrary.simpleMessage("Trade successfully"),
        "tradeUrlSteam":
            MessageLookupByLibrary.simpleMessage("Steam trade links."),
        "transactionBasicProcess":
            MessageLookupByLibrary.simpleMessage("Basic process of trading"),
        "transactionProcessCS2GO":
            MessageLookupByLibrary.simpleMessage("CS2GO  process of trading"),
        "transactionProcessInfoFirst": MessageLookupByLibrary.simpleMessage(
            "1. Sellers are listed to Steam inventory;"),
        "transactionProcessInfoFourth": MessageLookupByLibrary.simpleMessage(
            "4. The selling price responds to the transaction offer, the items arrive at the buyer\'s inventory, CS2GO makes payment to the seller, and the transaction is completed."),
        "transactionProcessInfoSecond":
            MessageLookupByLibrary.simpleMessage("2. Buyers pay to CS2GO;"),
        "transactionProcessInfoThird": MessageLookupByLibrary.simpleMessage(
            "3. The buyer sends the Steam transaction offer to the seller in CS2GO App;"),
        "transactionSuspendWait": MessageLookupByLibrary.simpleMessage(
            "Trading is pending, please be patient"),
        "trendRank": MessageLookupByLibrary.simpleMessage("Trend rank"),
        "turnToConfirm":
            MessageLookupByLibrary.simpleMessage("Go to token confirmation"),
        "turnToSteamSend":
            MessageLookupByLibrary.simpleMessage("Go to Steam for delivery"),
        "turnonShop": MessageLookupByLibrary.simpleMessage("Open Store"),
        "type": MessageLookupByLibrary.simpleMessage("Type"),
        "unitPrice": MessageLookupByLibrary.simpleMessage("The unit price"),
        "unknownError": MessageLookupByLibrary.simpleMessage("Unknown error"),
        "unknownOrderType":
            MessageLookupByLibrary.simpleMessage("Unknown order type"),
        "unknownWay": MessageLookupByLibrary.simpleMessage("Unknown way"),
        "unpublished": MessageLookupByLibrary.simpleMessage("Unpublished"),
        "updateNow": MessageLookupByLibrary.simpleMessage("Up date now"),
        "usHomeIntroduce": MessageLookupByLibrary.simpleMessage(
            "Find the best price for you here"),
        "useNewBankCardToWithdraw": MessageLookupByLibrary.simpleMessage(
            "Use new bank card to withdraw"),
        "userAgreement": MessageLookupByLibrary.simpleMessage("User agreement"),
        "versionUpdate": MessageLookupByLibrary.simpleMessage("Version update"),
        "viewing": MessageLookupByLibrary.simpleMessage("3D view"),
        "visitedPageDoesNotExist": MessageLookupByLibrary.simpleMessage(
            "The visited page does not exist"),
        "waitAMoment": MessageLookupByLibrary.simpleMessage(
            "View request has been initiated, please wait patiently"),
        "waitBuyerOffer":
            MessageLookupByLibrary.simpleMessage("Wait the buyer\'s offer"),
        "waitBuyerPay":
            MessageLookupByLibrary.simpleMessage("Wait buyer to pay"),
        "waitBuyerReceive": MessageLookupByLibrary.simpleMessage(
            "Waiting for the buyer to receive"),
        "waitOffer":
            MessageLookupByLibrary.simpleMessage("Waiting for the offer"),
        "waitPay": MessageLookupByLibrary.simpleMessage("waiting for pay"),
        "waitReceive":
            MessageLookupByLibrary.simpleMessage("Waiting for receive it"),
        "waitSellerSend": MessageLookupByLibrary.simpleMessage(
            "Waiting for the seller to deliver"),
        "waitSend":
            MessageLookupByLibrary.simpleMessage("waiting for delivery"),
        "waitYouConfirmOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for you to confirm the offer"),
        "waitYourOffer":
            MessageLookupByLibrary.simpleMessage("Waiting for your offer"),
        "waitYourReceive": MessageLookupByLibrary.simpleMessage(
            "Waiting for you to receive it"),
        "waitYourSend":
            MessageLookupByLibrary.simpleMessage("Waiting for you to send it"),
        "waitingBuyerResponseOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for the buyer to respond to the offer"),
        "waitingForPayCode": MessageLookupByLibrary.simpleMessage(
            "Wait to get the payment code"),
        "waitingMore": MessageLookupByLibrary.simpleMessage("Wait"),
        "waitingSellerOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for seller sending offer"),
        "waitingSellerResponseOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for the seller to respond to the offer"),
        "waitingToPay":
            MessageLookupByLibrary.simpleMessage("Waiting for your payment"),
        "waitingYouConfirmToken": MessageLookupByLibrary.simpleMessage(
            "Waiting for you to confirm the token"),
        "waitingYouResponseOffer": MessageLookupByLibrary.simpleMessage(
            "Waiting for your response to the offer"),
        "walletOrderDetail": MessageLookupByLibrary.simpleMessage("Detail"),
        "walletOrderInputMoney":
            MessageLookupByLibrary.simpleMessage("Please input money"),
        "walletOrderLookRechargeList":
            MessageLookupByLibrary.simpleMessage("Check recharge orders"),
        "walletOrderRecharge": MessageLookupByLibrary.simpleMessage("Recharge"),
        "walletOrderWithdrawal":
            MessageLookupByLibrary.simpleMessage("Withdraw"),
        "wantError": MessageLookupByLibrary.simpleMessage("Purchase failure"),
        "wantExpirePleaseReload": MessageLookupByLibrary.simpleMessage(
            "Purchase information has expired, please refresh the page"),
        "wantFrozenAmount":
            MessageLookupByLibrary.simpleMessage("Items, frozen amount"),
        "wantHadEndBalanceHadThaw": MessageLookupByLibrary.simpleMessage(
            "The purchase offer has been terminated and the balance unfrozen."),
        "wantInstructions":
            MessageLookupByLibrary.simpleMessage("Purchase instructions"),
        "wantLaunch":
            MessageLookupByLibrary.simpleMessage("Launch a purchase order"),
        "wantNoticeFirst": m27,
        "wantNoticeFirstSuffix": MessageLookupByLibrary.simpleMessage(
            "Otherwise deduct 2% of the purchase amount to the seller as compensation."),
        "wantNoticeSecond": MessageLookupByLibrary.simpleMessage(
            "2. Please do not modify or cancel the offer, which will result in permanent blocking of the purchase function."),
        "wantNoticeThird": MessageLookupByLibrary.simpleMessage(
            "3. Please use the purchase function reasonably and avoid frequent purchase initiation and cancellation"),
        "wantNum": MessageLookupByLibrary.simpleMessage("Purchase number"),
        "wantOrder": MessageLookupByLibrary.simpleMessage("Want order"),
        "wantPrice": MessageLookupByLibrary.simpleMessage("Purchase price"),
        "wantRecords":
            MessageLookupByLibrary.simpleMessage("Purchase order list"),
        "wantStopCompensateProvide": MessageLookupByLibrary.simpleMessage(
            "Refunded - 2% compensation to supplier"),
        "wantSuc":
            MessageLookupByLibrary.simpleMessage("Purchase successfully"),
        "wantSupply": MessageLookupByLibrary.simpleMessage("Wants supply"),
        "wantToBuy": MessageLookupByLibrary.simpleMessage("I want to purchase"),
        "wantTotalPrice":
            MessageLookupByLibrary.simpleMessage("Wanted total price"),
        "wantUnitPrice":
            MessageLookupByLibrary.simpleMessage("Purchase unit price"),
        "wanting": MessageLookupByLibrary.simpleMessage("Purchasing order"),
        "weaponMall": MessageLookupByLibrary.simpleMessage("Items store"),
        "web2dView": MessageLookupByLibrary.simpleMessage("2D view"),
        "webAbrasion": m28,
        "webActivityCumulativeRecharge":
            MessageLookupByLibrary.simpleMessage("Cumulative top-up award"),
        "webActivityFreeLottery":
            MessageLookupByLibrary.simpleMessage("CSGO skin free lottery"),
        "webActivityLotteryRulesFifth": MessageLookupByLibrary.simpleMessage(
            "5. CS2GO reserves the right of final interpretation of this activity."),
        "webActivityLotteryRulesFirst": MessageLookupByLibrary.simpleMessage(
            "***1. Each person can win one lucky draw every day."),
        "webActivityLotteryRulesFourth": MessageLookupByLibrary.simpleMessage(
            "4. The winning prize is only valid for the duration of the event."),
        "webActivityLotteryRulesSecond": MessageLookupByLibrary.simpleMessage(
            "***2. Bind others\' invitation code will get a lucky draw."),
        "webActivityLotteryRulesThird": MessageLookupByLibrary.simpleMessage(
            "****3. Each user invited will get an extra chance to draw a prize（Increase the number of draws to no more than 20 times）"),
        "webActivityRules":
            MessageLookupByLibrary.simpleMessage("The activity rules"),
        "webAwardRecord":
            MessageLookupByLibrary.simpleMessage("The winning record"),
        "webBankSlip": MessageLookupByLibrary.simpleMessage("Bank Slip number"),
        "webBannerShareIntroduceTitle":
            MessageLookupByLibrary.simpleMessage("CS2GO new features"),
        "webBind": MessageLookupByLibrary.simpleMessage("Bind"),
        "webCS2GOPlatform": MessageLookupByLibrary.simpleMessage(
            "CS2GO Steam items trading platform"),
        "webCancelCollection": MessageLookupByLibrary.simpleMessage(
            "Cancel collection successfully"),
        "webCancelFocus": MessageLookupByLibrary.simpleMessage("Unfollowed"),
        "webChangePhoneNumber":
            MessageLookupByLibrary.simpleMessage("Change phone number"),
        "webClose": MessageLookupByLibrary.simpleMessage("Close"),
        "webCollectionSuccess": MessageLookupByLibrary.simpleMessage("Marked"),
        "webComeBackTomorrowGetOnceTime": MessageLookupByLibrary.simpleMessage(
            "Come back tomorrow, once a day"),
        "webCongratulationsOnGetting": MessageLookupByLibrary.simpleMessage(
            "Congratulations! get a weapon name"),
        "webCopy": MessageLookupByLibrary.simpleMessage("Copy"),
        "webCopyFail": MessageLookupByLibrary.simpleMessage("Copy failed"),
        "webCopySuccess": MessageLookupByLibrary.simpleMessage("Copied"),
        "webDealMoney": MessageLookupByLibrary.simpleMessage("Amount payable"),
        "webDesc": MessageLookupByLibrary.simpleMessage(
            "CS2GO is a more convenient, cheaper and safer item trading platform. Buy items from CS2GO"),
        "webDownloadApp":
            MessageLookupByLibrary.simpleMessage("download cs2go"),
        "webDownloadLotteryPrizeAtNow": MessageLookupByLibrary.simpleMessage(
            "Download CS2GO and get your free lottery"),
        "webDownloadNow":
            MessageLookupByLibrary.simpleMessage("Download it now"),
        "webFasterCheaperSafer":
            MessageLookupByLibrary.simpleMessage("Faster, cheaper and safer"),
        "webFinishedText": MessageLookupByLibrary.simpleMessage("No more data"),
        "webFocusSuccess": MessageLookupByLibrary.simpleMessage("Followed"),
        "webGetItByCumulativeRechargeTen": MessageLookupByLibrary.simpleMessage(
            "The accumulated top-up > ฿ 10 can get it"),
        "webGetItByShare":
            MessageLookupByLibrary.simpleMessage("Share to get it"),
        "webGetItNow": MessageLookupByLibrary.simpleMessage("Get it now"),
        "webGoNow": MessageLookupByLibrary.simpleMessage("Go immediately"),
        "webGoodLuck": MessageLookupByLibrary.simpleMessage("Good luck!"),
        "webHadReceive":
            MessageLookupByLibrary.simpleMessage("Already received"),
        "webHadSelect": MessageLookupByLibrary.simpleMessage("Selected"),
        "webInputInviteCodeGetOneTime": MessageLookupByLibrary.simpleMessage(
            "Enter he invitation code, you and your friend will get an invitation each."),
        "webInputRechargeAmount": MessageLookupByLibrary.simpleMessage(
            "Please enter the purchase amount"),
        "webInviteFriend":
            MessageLookupByLibrary.simpleMessage("Invite friends"),
        "webInviteFriendGetLotteryTime": MessageLookupByLibrary.simpleMessage(
            "Invite friends to get a chance to  get your free lottery."),
        "webLoadErrorText": MessageLookupByLibrary.simpleMessage("Load failed"),
        "webLoadingText": MessageLookupByLibrary.simpleMessage("Loading"),
        "webLoginAndInputInviteCodeAddOnce": MessageLookupByLibrary.simpleMessage(
            "Login and put the invite code,  you and your friend will get one more change of the lottery."),
        "webLoosingText":
            MessageLookupByLibrary.simpleMessage("Release to refresh data"),
        "webLottery": MessageLookupByLibrary.simpleMessage("Lottery"),
        "webLotteryNoMoreTimes":
            MessageLookupByLibrary.simpleMessage("Run out of times"),
        "webLotteryTimes":
            MessageLookupByLibrary.simpleMessage("Remaining times"),
        "webOk": MessageLookupByLibrary.simpleMessage("OK"),
        "webPaidMyDues": MessageLookupByLibrary.simpleMessage("I have paid"),
        "webPaintSeed": m29,
        "webPayMethods":
            MessageLookupByLibrary.simpleMessage("Payment methods"),
        "webPaymentIntroduced": MessageLookupByLibrary.simpleMessage(
            "Please go to CS2GO APP to send a offer within 5 minutes after payment, and the seller will deliver the items within 12 hours after the offer is sent successfully。"),
        "webPaymentMethod":
            MessageLookupByLibrary.simpleMessage("Select payment method"),
        "webPhoneNotBind": MessageLookupByLibrary.simpleMessage("Unbound"),
        "webPleaseInputInviteCode": MessageLookupByLibrary.simpleMessage(
            "Please enter the invite code"),
        "webPleaseLogin": MessageLookupByLibrary.simpleMessage("Please log in"),
        "webPrizeProviding":
            MessageLookupByLibrary.simpleMessage("Provisioning in progress"),
        "webPrizeWaitProvide":
            MessageLookupByLibrary.simpleMessage("Waiting for providing"),
        "webPullingText":
            MessageLookupByLibrary.simpleMessage("Pulling to refresh"),
        "webReceive": MessageLookupByLibrary.simpleMessage("Receive"),
        "webReceiveFailed":
            MessageLookupByLibrary.simpleMessage("Failure to get it"),
        "webReceiveSuccess": MessageLookupByLibrary.simpleMessage("Got it"),
        "webRecharge": MessageLookupByLibrary.simpleMessage("Top up"),
        "webRechargeAmount":
            MessageLookupByLibrary.simpleMessage("Purchase amount"),
        "webRechargePrice":
            MessageLookupByLibrary.simpleMessage("Recharge amount"),
        "webRechargeState": MessageLookupByLibrary.simpleMessage("Status"),
        "webRegain": MessageLookupByLibrary.simpleMessage("Reacquire"),
        "webRegistrationTimeSteam":
            MessageLookupByLibrary.simpleMessage("Steam registration time"),
        "webRestsSet": MessageLookupByLibrary.simpleMessage("Other settings"),
        "webScanCode": MessageLookupByLibrary.simpleMessage(
            "[Scan the code to quickly complete verification]"),
        "webSelect": MessageLookupByLibrary.simpleMessage("Select"),
        "webSelectOneFromThree":
            MessageLookupByLibrary.simpleMessage("Select one of the three."),
        "webSellOnCS2GOMinimumHandlingCharge":
            MessageLookupByLibrary.simpleMessage(
                "Sell CSGO skin on CS2GO, the lowest fee in the world"),
        "webSeller": MessageLookupByLibrary.simpleMessage("Seller"),
        "webSendOfferPayAttentionToCheck": MessageLookupByLibrary.simpleMessage(
            "We are sending the trade offer, please check."),
        "webSendWelfare":
            MessageLookupByLibrary.simpleMessage("Welfare big broadcast!!"),
        "webShareGoodNewsToFriend": MessageLookupByLibrary.simpleMessage(
            "Share the good news to your friends."),
        "webSkinNumber": m30,
        "webSteamDescrip":
            MessageLookupByLibrary.simpleMessage("Steam trade status"),
        "webSteamMsgDefect": MessageLookupByLibrary.simpleMessage(
            "Steam information is incomplete."),
        "webSteamMsgDefectUnableToCollect": MessageLookupByLibrary.simpleMessage(
            "Your Steam information is incomplete and cannot be collected, please go to complete it"),
        "webStoreClose": MessageLookupByLibrary.simpleMessage("Close"),
        "webStoreOpen": MessageLookupByLibrary.simpleMessage("Open"),
        "webSuccessText":
            MessageLookupByLibrary.simpleMessage("Refresh successfully"),
        "webThankYouForYourPatronage":
            MessageLookupByLibrary.simpleMessage("Thank you for coming"),
        "webWantBid": MessageLookupByLibrary.simpleMessage("Bid"),
        "webYouHavRecharge":
            MessageLookupByLibrary.simpleMessage("You have topped up."),
        "webYourFriendInviteCode": m31,
        "webYourTotalLotteryTimes": m32,
        "wechatPay": MessageLookupByLibrary.simpleMessage("WechatPay"),
        "welcomeCs2goCookie":
            MessageLookupByLibrary.simpleMessage("Welcome to CS2GO"),
        "welcomeToCS2GO":
            MessageLookupByLibrary.simpleMessage("Welcome to CS2GO"),
        "whatIs": MessageLookupByLibrary.simpleMessage("What is"),
        "whycs2go": MessageLookupByLibrary.simpleMessage("Why choose CS2GO？"),
        "withIn30Days": MessageLookupByLibrary.simpleMessage("Within 30 days"),
        "withIn3Days": MessageLookupByLibrary.simpleMessage("Within 3 days"),
        "withIn7Days": MessageLookupByLibrary.simpleMessage("Within 7 days"),
        "withdrawAmount":
            MessageLookupByLibrary.simpleMessage("Money to withdraw"),
        "withdrawIncomeAccount":
            MessageLookupByLibrary.simpleMessage("Account to receive"),
        "withdrawLog": MessageLookupByLibrary.simpleMessage("Withdraw history"),
        "withdrawNote": MessageLookupByLibrary.simpleMessage("Withdraw notice"),
        "withdrawNote1": m33,
        "withdrawNote2": m34,
        "withdrawNote3": MessageLookupByLibrary.simpleMessage(
            "3. For large withdrawals, please"),
        "withdrawNote4": MessageLookupByLibrary.simpleMessage(
            "4. Please contact customer service in case of any problem with cash withdrawal"),
        "wrongSteamAccountError": MessageLookupByLibrary.simpleMessage(
            "Wrong Steam account, please login again."),
        "yesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
        "youCancelOrder": MessageLookupByLibrary.simpleMessage(
            "You have cancelled the order"),
        "youHaveBuyTradeOfferNeedsHandle": m35,
        "youHaveSellTradeOfferNeedsHandle": m36,
        "youShouldResponseInTimeAfterBuy": m37,
        "yourAccountBuyForbidden": MessageLookupByLibrary.simpleMessage(
            "It is detected that your account has been violated and the purchase function has been banned. Please try again later"),
        "yourAccountForbidden": m38,
        "yourInviteCode": m39,
        "yourInviteUrl": m40,
        "yourSteamHasNoGuard": MessageLookupByLibrary.simpleMessage(
            "Your Steam account has no guard"),
        "yourSteamInventoryInvisiblePleaseOpenIt":
            MessageLookupByLibrary.simpleMessage(
                "It is detected that your Steam inventory is not public, please set it to public first (there is a delay after setting takes effect)"),
        "yourSteamUnableToTradePleaseTryAgainLater":
            MessageLookupByLibrary.simpleMessage(
                "Your Steam unable to trade, please try again later")
      };
}
